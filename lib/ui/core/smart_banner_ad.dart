import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart' as gma;

import '../../data/ads/ad_config.dart';
import '../../data/ads/ad_manager.dart';
import 'app_theme.dart';

/// Adaptive bottom Google AdMob banner with clear visual separation from
/// interactive controls to comply with AdMob & App Store policies.
class SmartBannerAd extends StatefulWidget {
  const SmartBannerAd({super.key, required this.adManager});

  final AdManager adManager;

  @override
  State<SmartBannerAd> createState() => _SmartBannerAdState();
}

class _SmartBannerAdState extends State<SmartBannerAd> {
  gma.BannerAd? _admobBanner;
  bool _admobLoaded = false;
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
    final width = MediaQuery.of(context).size.width.truncate().clamp(320, 728);
    unawaited(_loadAdMob(width));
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
          if (mounted) setState(() => _admobLoaded = false);
        },
      ),
    );
    _admobBanner = banner;
    await banner.load();
  }

  void _disposeAds() {
    _admobBanner?.dispose();
    _admobBanner = null;
    _admobLoaded = false;
  }

  @override
  void dispose() {
    widget.adManager.removeListener(_onManagerChanged);
    _disposeAds();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.adManager.isSupportedPlatform ||
        !_admobLoaded ||
        _admobBanner == null) {
      return const SizedBox.shrink();
    }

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
        child: SizedBox(
          width: _admobBanner!.size.width.toDouble(),
          height: _admobBanner!.size.height.toDouble(),
          child: gma.AdWidget(ad: _admobBanner!),
        ),
      ),
    );
  }
}
