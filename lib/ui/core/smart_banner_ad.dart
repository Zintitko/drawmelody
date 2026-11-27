import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart' as gma;
import 'package:yandex_mobileads/mobile_ads.dart' as ym;

import '../../data/ads/ad_config.dart';
import '../../data/ads/ad_manager.dart';
import 'app_theme.dart';

/// Adaptive bottom banner that requests from [AdManager.primaryNetwork] first
/// and sequentially falls back to [AdManager.secondaryNetwork] ONLY on error.
/// Never requests both networks in parallel and keeps clear visual separation
/// from interactive controls to comply with AdMob & App Store policies.
class SmartBannerAd extends StatefulWidget {
  const SmartBannerAd({super.key, required this.adManager});

  final AdManager adManager;

  @override
  State<SmartBannerAd> createState() => _SmartBannerAdState();
}

class _SmartBannerAdState extends State<SmartBannerAd> {
  gma.BannerAd? _admobBanner;
  bool _admobLoaded = false;

  ym.BannerAd? _yandexBanner;
  bool _yandexLoaded = false;

  AdNetwork? _activeNetwork;
  bool _triedFallback = false;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    widget.adManager.addListener(_onManagerChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeStart();
  }

  void _onManagerChanged() {
    if (!mounted) return;
    _maybeStart();
  }

  void _maybeStart() {
    if (_started ||
        !widget.adManager.isSupportedPlatform ||
        !widget.adManager.isInitialized) {
      return;
    }
    _started = true;
    _loadNetwork(widget.adManager.primaryNetwork);
  }

  void _loadNetwork(AdNetwork network) {
    _disposeAds();
    _activeNetwork = network;
    final width = MediaQuery.of(context).size.width.truncate().clamp(320, 728);

    if (network == AdNetwork.admob) {
      _loadAdMob(width);
    } else {
      _loadYandex(width);
    }
  }

  Future<void> _loadAdMob(int width) async {
    final size =
        await gma.AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
              width,
            ) ??
            gma.AdSize.banner;
    if (!mounted) return;

    final banner = gma.BannerAd(
      adUnitId: AdConfig.admobBannerUnitId,
      size: size,
      request: const gma.AdRequest(),
      listener: gma.BannerAdListener(
        onAdLoaded: (_) {
          if (!mounted) return;
          setState(() => _admobLoaded = true);
        },
        onAdFailedToLoad: (ad, err) {
          ad.dispose();
          _admobBanner = null;
          debugPrint('[SmartBannerAd] AdMob failed: $err');
          _fallbackIfPossible();
        },
      ),
    );
    _admobBanner = banner;
    await banner.load();
  }

  void _loadYandex(int width) {
    final banner = ym.BannerAd(
      adUnitId: AdConfig.yandexBannerUnitId,
      adSize: ym.BannerAdSize.sticky(width: width),
      adRequest: const ym.AdRequest(),
      onAdLoaded: () {
        if (!mounted) return;
        setState(() => _yandexLoaded = true);
      },
      onAdFailedToLoad: (err) {
        debugPrint('[SmartBannerAd] Yandex failed: ${err.description}');
        _fallbackIfPossible();
      },
    );
    _yandexBanner = banner;
    setState(() {});
  }

  void _fallbackIfPossible() {
    if (!mounted || _triedFallback) {
      if (mounted) setState(() {});
      return;
    }
    _triedFallback = true;
    _loadNetwork(widget.adManager.secondaryNetwork);
  }

  void _disposeAds() {
    _admobBanner?.dispose();
    _admobBanner = null;
    _admobLoaded = false;

    if (_yandexBanner != null) {
      unawaited(_yandexBanner!.destroy());
      _yandexBanner = null;
    }
    _yandexLoaded = false;
  }

  @override
  void dispose() {
    widget.adManager.removeListener(_onManagerChanged);
    _disposeAds();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.adManager.isSupportedPlatform) {
      return const SizedBox.shrink();
    }

    if (_activeNetwork == AdNetwork.admob &&
        _admobLoaded &&
        _admobBanner != null) {
      return _framed(
        SizedBox(
          width: _admobBanner!.size.width.toDouble(),
          height: _admobBanner!.size.height.toDouble(),
          child: gma.AdWidget(ad: _admobBanner!),
        ),
      );
    }

    if (_activeNetwork == AdNetwork.yandex && _yandexBanner != null) {
      // Yandex BannerAd platform view triggers loading when mounted.
      return AnimatedOpacity(
        opacity: _yandexLoaded ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 180),
        child: _yandexLoaded
            ? _framed(ym.AdWidget(bannerAd: _yandexBanner!))
            : SizedBox(
                height: 1,
                child: ym.AdWidget(bannerAd: _yandexBanner!),
              ),
      );
    }

    return const SizedBox.shrink();
  }

  Widget _framed(Widget child) {
    return Container(
      width: double.infinity,
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 4),
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.cardStroke)),
      ),
      child: SafeArea(
        top: false,
        child: child,
      ),
    );
  }
}
