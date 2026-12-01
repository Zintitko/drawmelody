import 'dart:async';
import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart' as gma;

import '../services/app_prefs.dart';
import 'ad_config.dart';

/// Policy-compliant Google AdMob manager:
/// - Requests UMP GDPR consent + iOS ATT before initializing Google Mobile Ads
/// - Uniform behavior worldwide (no region/storefront branching)
/// - Respects fullscreen ad guards & cooldowns
class AdManager extends ChangeNotifier {
  AdManager({required AppPrefs prefs}) : _prefs = prefs;

  // Kept for constructor compatibility across screens.
  // ignore: unused_field
  final AppPrefs _prefs;

  bool _initialized = false;
  bool _initializing = false;
  bool _isShowingFullscreenAd = false;
  bool _consentGranted = false;

  gma.InterstitialAd? _admobInterstitial;
  bool _loadingInterstitial = false;
  DateTime? _lastInterstitialShownAt;

  bool get isSupportedPlatform =>
      !kIsWeb && (Platform.isIOS || Platform.isAndroid);
  bool get isInitialized => _initialized;
  bool get consentGranted => _consentGranted;

  Future<void> initialize() async {
    if (_initialized || _initializing || !isSupportedPlatform) return;
    _initializing = true;

    try {
      // 1. GDPR / UMP Consent (EEA/UK/CH) before initializing AdMob SDK
      final umpOk = await _requestUmpConsent();

      // 2. iOS App Tracking Transparency (ATT)
      final attOk = await _requestAttIfNeeded();
      _consentGranted = umpOk && attOk;

      // 3. Initialize Google Mobile Ads SDK
      await gma.MobileAds.instance.initialize();

      _initialized = true;
      notifyListeners();

      // 4. Preload one interstitial for post-export transitions
      unawaited(_preloadInterstitial());
    } catch (e) {
      debugPrint('[AdManager] init error: $e');
    } finally {
      _initializing = false;
    }
  }

  /// Shows a preloaded interstitial after a completed WAV/MIDI export while
  /// respecting the cooldown window.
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

    unawaited(_preloadInterstitial());
    return false;
  }

  /// Opt-in rewarded video via Google AdMob.
  /// Returns `true` ONLY when the SDK invokes its verified reward callback.
  Future<bool> showRewardedAd() async {
    if (!isSupportedPlatform || _isShowingFullscreenAd) return false;
    if (!_initialized) await initialize();
    if (!_initialized) return false;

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
    if (ad == null) return false;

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

  Future<void> _preloadInterstitial() async {
    if (_loadingInterstitial || !_initialized || _admobInterstitial != null) {
      return;
    }
    _loadingInterstitial = true;
    try {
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
      await c.future;
    } finally {
      _loadingInterstitial = false;
    }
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
    _admobInterstitial?.dispose();
    super.dispose();
  }
}
