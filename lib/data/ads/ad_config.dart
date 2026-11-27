import 'dart:io';

import 'package:flutter/foundation.dart';

enum AdNetwork { admob, yandex }

class AdConfig {
  const AdConfig._();

  /// Automatically serves Google/Yandex official test ads in Debug builds to
  /// prevent invalid-traffic policy violations during development, and live
  /// production ad units in Profile/Release builds.
  static const bool useTestAds = kDebugMode;

  /// Global minimum interval between interstitial impressions across BOTH networks.
  static const Duration interstitialCooldown = Duration(seconds: 60);

  /// Minimum interval between App Open ad impressions on foreground resume.
  static const Duration appOpenCooldown = Duration(minutes: 2);

  /// Google AdMob policy: cached App Open ads expire after 4 hours.
  static const Duration appOpenMaxCacheAge = Duration(hours: 4);

  /// Number of verified rewarded video views required to permanently unlock a feature.
  static const int rewardWatchesRequired = 3;

  /// Yandex Mobile Ads App ID (reference): 20523755
  static const String yandexAppId = '20523755';

  /// Google AdMob App ID (Draw Music: Melody Maker):
  static const String admobAppId = 'ca-app-pub-6687779687898901~2221136824';

  /// Countries routed to Yandex as primary network (supports both StoreKit alpha-3
  /// and Locale alpha-2 codes).
  static const Set<String> yandexPrimaryCountries = {
    'RUS',
    'RU',
    'BLR',
    'BY',
  };

  static AdNetwork primaryNetworkForCountry(String? countryCode) {
    final normalized = countryCode?.trim().toUpperCase();
    if (normalized != null && yandexPrimaryCountries.contains(normalized)) {
      return AdNetwork.yandex;
    }
    return AdNetwork.admob;
  }

  static AdNetwork secondaryNetworkFor(AdNetwork primary) =>
      primary == AdNetwork.yandex ? AdNetwork.admob : AdNetwork.yandex;

  // --- Google AdMob Unit IDs (Draw Music: Melody Maker) ---
  static String get admobAppOpenUnitId {
    if (useTestAds) {
      return Platform.isIOS
          ? 'ca-app-pub-3940256099942544/5575463023'
          : 'ca-app-pub-3940256099942544/9257395921';
    }
    return 'ca-app-pub-6687779687898901/8376974923';
  }

  static String get admobBannerUnitId {
    if (useTestAds) {
      return Platform.isIOS
          ? 'ca-app-pub-3940256099942544/2435281174'
          : 'ca-app-pub-3940256099942544/9214589741';
    }
    return 'ca-app-pub-6687779687898901/7153578502';
  }

  static String get admobInterstitialUnitId {
    if (useTestAds) {
      return Platform.isIOS
          ? 'ca-app-pub-3940256099942544/4411468910'
          : 'ca-app-pub-3940256099942544/1033173712';
    }
    return 'ca-app-pub-6687779687898901/1979087538';
  }

  static String get admobRewardedUnitId {
    if (useTestAds) {
      return Platform.isIOS
          ? 'ca-app-pub-3940256099942544/1712485313'
          : 'ca-app-pub-3940256099942544/5224354917';
    }
    return 'ca-app-pub-6687779687898901/9690056594';
  }

  // --- Yandex Mobile Ads Unit IDs (App ID: 20523755) ---
  static String get yandexBannerUnitId {
    if (useTestAds) return 'demo-banner-yandex';
    return 'R-M-20523755-1';
  }

  static String get yandexInterstitialUnitId {
    if (useTestAds) return 'demo-interstitial-yandex';
    return 'R-M-20523755-2';
  }

  static String get yandexRewardedUnitId {
    if (useTestAds) return 'demo-rewarded-yandex';
    return 'R-M-20523755-3';
  }
}
