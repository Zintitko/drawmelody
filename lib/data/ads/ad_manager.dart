import 'dart:async';
import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart' as gma;
import 'package:yandex_mobileads/mobile_ads.dart' as ym;

import '../services/app_prefs.dart';
import 'ad_config.dart';

/// Unified Geo-Routed AdManager with sequential fallback:
/// - RUS / BLR -> Yandex Mobile Ads primary, AdMob fallback
/// - Rest of World -> Google AdMob primary (including App Open), Yandex fallback
///
/// Strictly enforces:
/// - UMP GDPR consent + iOS ATT before initializing either SDK
/// - Sequential requests only (never parallel dual-network requests)
/// - Global fullscreen ad guard & cooldowns across Interstitial, Rewarded, and App Open
/// - Verified reward callback before granting reward credit
class AdManager extends ChangeNotifier {
  AdManager({required AppPrefs prefs}) : _prefs = prefs;

  static const _geoChannel = MethodChannel('com.ezpro.drawmusic/geo');

  final AppPrefs _prefs;

  bool _initialized = false;
  bool _initializing = false;
  bool _isShowingFullscreenAd = false;
  String? _countryCode;
  AdNetwork _primaryNetwork = AdNetwork.admob;
  AdNetwork _secondaryNetwork = AdNetwork.yandex;
  bool _consentGranted = false;

  // Cached interstitial (only ONE loaded at a time, never both in parallel).
  gma.InterstitialAd? _admobInterstitial;
  ym.InterstitialAd? _yandexInterstitial;
  bool _loadingInterstitial = false;
  DateTime? _lastInterstitialShownAt;

  // Cached AdMob App Open ad (Rest of World, 4-hour cache freshness policy).
  gma.AppOpenAd? _admobAppOpen;
  DateTime? _appOpenLoadedAt;
  bool _loadingAppOpen = false;
  DateTime? _lastAppOpenShownAt;

  bool get isSupportedPlatform =>
      !kIsWeb && (Platform.isIOS || Platform.isAndroid);
  bool get isInitialized => _initialized;
  String? get countryCode => _countryCode;
  AdNetwork get primaryNetwork => _primaryNetwork;
  AdNetwork get secondaryNetwork => _secondaryNetwork;
  bool get consentGranted => _consentGranted;

  Future<void> initialize() async {
    if (_initialized || _initializing || !isSupportedPlatform) return;
    _initializing = true;

    try {
      // 1. Geo detection via iOS StoreKit Storefront (fallback: device locale)
      _countryCode = await _detectCountryCode();
      _primaryNetwork = AdConfig.primaryNetworkForCountry(_countryCode);
      _secondaryNetwork = AdConfig.secondaryNetworkFor(_primaryNetwork);
      debugPrint(
        '[AdManager] country=$_countryCode primary=$_primaryNetwork secondary=$_secondaryNetwork testAds=${AdConfig.useTestAds}',
      );

      // 2. GDPR / UMP Consent (EEA/UK/CH) before initializing ad SDKs
      final umpOk = await _requestUmpConsent();

      // 3. iOS App Tracking Transparency (ATT)
      final attOk = await _requestAttIfNeeded();
      _consentGranted = umpOk && attOk;

      // 4. Configure & initialize Yandex SDK
      await ym.MobileAds.setUserConsent(_consentGranted);
      await ym.MobileAds.initialize();

      // 5. Initialize Google Mobile Ads SDK
      await gma.MobileAds.instance.initialize();

      _initialized = true;
      notifyListeners();

      // 6. Preload one interstitial sequentially (Primary -> Fallback on error)
      //    and App Open ad for AdMob-primary regions.
      unawaited(_preloadInterstitial());
      if (_primaryNetwork == AdNetwork.admob) {
        unawaited(_preloadAppOpen());
      }
    } catch (e) {
      debugPrint('[AdManager] init error: $e');
    } finally {
      _initializing = false;
    }
  }

  /// Shows a preloaded AdMob App Open ad when returning to the foreground.
  /// Never shown during first-run onboarding, while another fullscreen ad is
  /// active, or within cooldown windows.
  Future<bool> showAppOpenIfAllowed() async {
    if (!isSupportedPlatform ||
        !_initialized ||
        _isShowingFullscreenAd ||
        !_prefs.onboardingDone ||
        _primaryNetwork != AdNetwork.admob) {
      return false;
    }

    final now = DateTime.now();
    if (_lastAppOpenShownAt != null &&
        now.difference(_lastAppOpenShownAt!) < AdConfig.appOpenCooldown) {
      return false;
    }
    if (_lastInterstitialShownAt != null &&
        now.difference(_lastInterstitialShownAt!) <
            AdConfig.interstitialCooldown) {
      return false;
    }

    final ad = _admobAppOpen;
    final loadedAt = _appOpenLoadedAt;
    if (ad == null ||
        loadedAt == null ||
        now.difference(loadedAt) >= AdConfig.appOpenMaxCacheAge) {
      ad?.dispose();
      _admobAppOpen = null;
      _appOpenLoadedAt = null;
      unawaited(_preloadAppOpen());
      return false;
    }

    _admobAppOpen = null;
    _appOpenLoadedAt = null;
    _isShowingFullscreenAd = true;
    final done = Completer<bool>();
    ad.fullScreenContentCallback = gma.FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _isShowingFullscreenAd = false;
        _lastAppOpenShownAt = DateTime.now();
        unawaited(_preloadAppOpen());
        if (!done.isCompleted) done.complete(true);
      },
      onAdFailedToShowFullScreenContent: (a, _) {
        a.dispose();
        _isShowingFullscreenAd = false;
        unawaited(_preloadAppOpen());
        if (!done.isCompleted) done.complete(false);
      },
    );
    await ad.show();
    return done.future;
  }

  Future<void> _preloadAppOpen() async {
    if (_loadingAppOpen ||
        !_initialized ||
        _primaryNetwork != AdNetwork.admob ||
        _admobAppOpen != null) {
      return;
    }
    _loadingAppOpen = true;
    try {
      final c = Completer<void>();
      await gma.AppOpenAd.load(
        adUnitId: AdConfig.admobAppOpenUnitId,
        request: const gma.AdRequest(),
        adLoadCallback: gma.AppOpenAdLoadCallback(
          onAdLoaded: (ad) {
            _admobAppOpen = ad;
            _appOpenLoadedAt = DateTime.now();
            if (!c.isCompleted) c.complete();
          },
          onAdFailedToLoad: (err) {
            debugPrint('[AdManager] AdMob app open load error: $err');
            if (!c.isCompleted) c.complete();
          },
        ),
      );
      await c.future;
    } finally {
      _loadingAppOpen = false;
    }
  }

  /// Shows a preloaded interstitial at a natural transition (e.g. post-export)
  /// while respecting the global cooldown across both networks.
  Future<bool> showInterstitialIfAllowed() async {
    if (!isSupportedPlatform || !_initialized || _isShowingFullscreenAd) {
      return false;
    }

    final last = _lastInterstitialShownAt;
    if (last != null &&
        DateTime.now().difference(last) < AdConfig.interstitialCooldown) {
      return false;
    }

    final admobAd = _admobInterstitial;
    if (admobAd != null) {
      _admobInterstitial = null;
      _isShowingFullscreenAd = true;
      final done = Completer<bool>();
      admobAd.fullScreenContentCallback = gma.FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _isShowingFullscreenAd = false;
          _lastInterstitialShownAt = DateTime.now();
          unawaited(_preloadInterstitial());
          if (!done.isCompleted) done.complete(true);
        },
        onAdFailedToShowFullScreenContent: (ad, _) {
          ad.dispose();
          _isShowingFullscreenAd = false;
          unawaited(_preloadInterstitial());
          if (!done.isCompleted) done.complete(false);
        },
      );
      await admobAd.show();
      return done.future;
    }

    final yandexAd = _yandexInterstitial;
    if (yandexAd != null) {
      _yandexInterstitial = null;
      _isShowingFullscreenAd = true;
      await yandexAd.setAdEventListener(
        eventListener: ym.InterstitialAdEventListener(
          onAdDismissed: () {
            _isShowingFullscreenAd = false;
            _lastInterstitialShownAt = DateTime.now();
            unawaited(yandexAd.destroy());
            unawaited(_preloadInterstitial());
          },
          onAdFailedToShow: (_) {
            _isShowingFullscreenAd = false;
            unawaited(yandexAd.destroy());
            unawaited(_preloadInterstitial());
          },
        ),
      );
      await yandexAd.show();
      await yandexAd.waitForDismiss();
      _isShowingFullscreenAd = false;
      return true;
    }

    // Nothing ready yet — kick off a background preload for next transition.
    unawaited(_preloadInterstitial());
    return false;
  }

  /// Opt-in rewarded video with sequential fallback (Primary -> Secondary).
  /// Returns `true` ONLY when the SDK invokes its verified reward callback.
  Future<bool> showRewardedAd() async {
    if (!isSupportedPlatform || _isShowingFullscreenAd) return false;
    if (!_initialized) await initialize();
    if (!_initialized) return false;

    final primaryAttempt = await _loadAndShowRewarded(_primaryNetwork);
    if (primaryAttempt != null) return primaryAttempt;

    debugPrint(
      '[AdManager] Primary rewarded ($_primaryNetwork) failed to load; falling back to $_secondaryNetwork',
    );
    final secondaryAttempt = await _loadAndShowRewarded(_secondaryNetwork);
    return secondaryAttempt ?? false;
  }

  /// Returns `true` if reward earned, `false` if shown & closed early,
  /// or `null` if the ad failed to load (triggering fallback).
  Future<bool?> _loadAndShowRewarded(AdNetwork network) {
    return network == AdNetwork.admob
        ? _loadAndShowAdMobRewarded()
        : _loadAndShowYandexRewarded();
  }

  Future<bool?> _loadAndShowAdMobRewarded() async {
    final loadCompleter = Completer<gma.RewardedAd?>();
    await gma.RewardedAd.load(
      adUnitId: AdConfig.admobRewardedUnitId,
      request: const gma.AdRequest(),
      rewardedAdLoadCallback: gma.RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          if (!loadCompleter.isCompleted) loadCompleter.complete(ad);
        },
        onAdFailedToLoad: (error) {
          debugPrint('[AdManager] AdMob rewarded load error: $error');
          if (!loadCompleter.isCompleted) loadCompleter.complete(null);
        },
      ),
    );

    final ad = await loadCompleter.future;
    if (ad == null) return null;

    bool earned = false;
    _isShowingFullscreenAd = true;
    final dismissCompleter = Completer<bool>();
    ad.fullScreenContentCallback = gma.FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _isShowingFullscreenAd = false;
        if (!dismissCompleter.isCompleted) dismissCompleter.complete(earned);
      },
      onAdFailedToShowFullScreenContent: (a, _) {
        a.dispose();
        _isShowingFullscreenAd = false;
        if (!dismissCompleter.isCompleted) dismissCompleter.complete(false);
      },
    );

    await ad.show(
      onUserEarnedReward: (_, _) {
        earned = true;
      },
    );
    return dismissCompleter.future;
  }

  Future<bool?> _loadAndShowYandexRewarded() async {
    final loadCompleter = Completer<ym.RewardedAd?>();
    ym.RewardedAdLoader? loader;
    try {
      loader = await ym.RewardedAdLoader.create(
        onAdLoaded: (ad) {
          if (!loadCompleter.isCompleted) loadCompleter.complete(ad);
        },
        onAdFailedToLoad: (error) {
          debugPrint('[AdManager] Yandex rewarded load error: ${error.description}');
          if (!loadCompleter.isCompleted) loadCompleter.complete(null);
        },
      );
      await loader.loadAd(
        adRequestConfiguration: ym.AdRequestConfiguration(
          adUnitId: AdConfig.yandexRewardedUnitId,
        ),
      );
    } catch (e) {
      debugPrint('[AdManager] Yandex rewarded exception: $e');
      if (!loadCompleter.isCompleted) loadCompleter.complete(null);
    }

    final ad = await loadCompleter.future;
    unawaited(loader?.destroy());
    if (ad == null) return null;

    bool earned = false;
    _isShowingFullscreenAd = true;
    await ad.setAdEventListener(
      eventListener: ym.RewardedAdEventListener(
        onRewarded: (_) {
          earned = true;
        },
        onAdDismissed: () {
          _isShowingFullscreenAd = false;
          unawaited(ad.destroy());
        },
        onAdFailedToShow: (_) {
          _isShowingFullscreenAd = false;
          unawaited(ad.destroy());
        },
      ),
    );
    await ad.show();
    final reward = await ad.waitForDismiss();
    _isShowingFullscreenAd = false;
    return earned || reward != null;
  }

  Future<void> _preloadInterstitial() async {
    if (_loadingInterstitial ||
        !_initialized ||
        _admobInterstitial != null ||
        _yandexInterstitial != null) {
      return;
    }
    _loadingInterstitial = true;
    try {
      final loadedPrimary = await _loadInterstitialFrom(_primaryNetwork);
      if (!loadedPrimary) {
        await _loadInterstitialFrom(_secondaryNetwork);
      }
    } finally {
      _loadingInterstitial = false;
    }
  }

  Future<bool> _loadInterstitialFrom(AdNetwork network) async {
    if (network == AdNetwork.admob) {
      final c = Completer<bool>();
      await gma.InterstitialAd.load(
        adUnitId: AdConfig.admobInterstitialUnitId,
        request: const gma.AdRequest(),
        adLoadCallback: gma.InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _admobInterstitial = ad;
            if (!c.isCompleted) c.complete(true);
          },
          onAdFailedToLoad: (err) {
            debugPrint('[AdManager] AdMob interstitial load error: $err');
            if (!c.isCompleted) c.complete(false);
          },
        ),
      );
      return c.future;
    }

    final c = Completer<bool>();
    ym.InterstitialAdLoader? loader;
    try {
      loader = await ym.InterstitialAdLoader.create(
        onAdLoaded: (ad) {
          _yandexInterstitial = ad;
          if (!c.isCompleted) c.complete(true);
        },
        onAdFailedToLoad: (err) {
          debugPrint('[AdManager] Yandex interstitial load error: ${err.description}');
          if (!c.isCompleted) c.complete(false);
        },
      );
      await loader.loadAd(
        adRequestConfiguration: ym.AdRequestConfiguration(
          adUnitId: AdConfig.yandexInterstitialUnitId,
        ),
      );
      final ok = await c.future;
      unawaited(loader.destroy());
      return ok;
    } catch (e) {
      debugPrint('[AdManager] Yandex interstitial exception: $e');
      unawaited(loader?.destroy());
      return false;
    }
  }

  Future<String?> _detectCountryCode() async {
    if (Platform.isIOS) {
      try {
        final storefront =
            await _geoChannel.invokeMethod<String>('getStorefrontCountryCode');
        if (storefront != null && storefront.isNotEmpty) {
          return storefront.toUpperCase();
        }
      } catch (e) {
        debugPrint('[AdManager] Storefront channel error: $e');
      }
    }
    final localeCountry = PlatformDispatcher.instance.locale.countryCode;
    return localeCountry?.toUpperCase();
  }

  Future<bool> _requestUmpConsent() async {
    final completer = Completer<bool>();
    try {
      final params = gma.ConsentRequestParameters();
      gma.ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () async {
          gma.ConsentForm.loadAndShowConsentFormIfRequired((_) async {
            final canRequest =
                await gma.ConsentInformation.instance.canRequestAds();
            if (!completer.isCompleted) completer.complete(canRequest);
          });
        },
        (error) {
          debugPrint('[AdManager] UMP error: ${error.message}');
          if (!completer.isCompleted) completer.complete(false);
        },
      );
      return await completer.future.timeout(
        const Duration(seconds: 6),
        onTimeout: () => false,
      );
    } catch (_) {
      return false;
    }
  }

  Future<bool> _requestAttIfNeeded() async {
    if (!Platform.isIOS) return true;
    try {
      var status = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (status == TrackingStatus.notDetermined) {
        await Future<void>.delayed(const Duration(milliseconds: 350));
        status = await AppTrackingTransparency.requestTrackingAuthorization();
      }
      return status == TrackingStatus.authorized;
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    _admobAppOpen?.dispose();
    _admobInterstitial?.dispose();
    unawaited(_yandexInterstitial?.destroy());
    super.dispose();
  }
}
