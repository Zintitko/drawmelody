import 'dart:io';

import 'package:flutter/foundation.dart';

class AdConfig {
  const AdConfig._();

  /// Automatically serves Google official test ads in Debug builds to
  /// prevent invalid-traffic policy violations during development, and live
  /// production ad units in Profile/Release builds.
  static const bool useTestAds = kDebugMode;

  /// Minimum interval between post-export interstitial impressions.
  static const Duration interstitialCooldown = Duration(seconds: 90);

  /// Number of verified rewarded video views required when optional reward
  /// unlocks are enabled.
  static const int rewardWatchesRequired = 3;

  /// Google AdMob App ID (Draw Music: Melody Maker):
  static const String admobAppId = 'ca-app-pub-6687779687898901~2221136824';

  // --- Google AdMob Unit IDs (Draw Music: Melody Maker) ---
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
}
