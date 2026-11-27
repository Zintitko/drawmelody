import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/instrument.dart';
import 'ad_config.dart';

/// Persists 3-watch rewarded ad progress per lockable feature.
/// Progress is incremented ONLY after a verified SDK reward callback.
class RewardUnlockService extends ChangeNotifier {
  RewardUnlockService({
    required SharedPreferences storage,
  }) : _storage = storage;

  static const _prefix = 'reward_unlock_watches_';

  final SharedPreferences _storage;

  /// Bonus instruments unlockable permanently after 3 rewarded ad views.
  static const Set<Instrument> lockedInstruments = {
    Instrument.saxophone,
    Instrument.strings,
    Instrument.chime,
    Instrument.bells,
    Instrument.electronicBass,
  };

  /// Bonus templates unlockable permanently after 3 rewarded ad views.
  static const Set<String> lockedTemplateIds = {
    'tpl_saucer',
    'tpl_pixel_arcade',
    'tpl_jazz_cat',
  };

  /// Bonus background photos unlockable permanently after 3 rewarded ad views.
  static const Set<String> lockedBackgroundPaths = {
    'background/bg_8.png',
    'background/bg_9.png',
    'background/bg_10.png',
    'background/bg_11.png',
    'background/bg_12.png',
    'background/bg_13.png',
    'background/bg_14.png',
    'background/bg_15.png',
  };

  static String instrumentFeatureKey(Instrument inst) => 'inst_${inst.jsonName}';
  static String templateFeatureKey(String tplId) => 'tpl_$tplId';
  static String backgroundFeatureKey(String path) => 'bg_$path';

  int get requiredWatches => AdConfig.rewardWatchesRequired;

  int watchCount(String featureKey) =>
      (_storage.getInt('$_prefix$featureKey') ?? 0).clamp(0, requiredWatches);

  int remainingWatches(String featureKey) =>
      (requiredWatches - watchCount(featureKey)).clamp(0, requiredWatches);

  bool isFeatureUnlocked(String featureKey) =>
      watchCount(featureKey) >= requiredWatches;

  bool isInstrumentLocked(Instrument inst) {
    if (!lockedInstruments.contains(inst)) return false;
    return !isFeatureUnlocked(instrumentFeatureKey(inst));
  }

  bool isTemplateLocked(String tplId) {
    if (!lockedTemplateIds.contains(tplId)) return false;
    return !isFeatureUnlocked(templateFeatureKey(tplId));
  }

  bool isBackgroundLocked(String path) {
    if (!lockedBackgroundPaths.contains(path)) return false;
    return !isFeatureUnlocked(backgroundFeatureKey(path));
  }

  /// Records one verified rewarded ad view for [featureKey].
  /// Returns `true` if this view completed the unlock (reached 3/3).
  Future<bool> recordVerifiedReward(String featureKey) async {
    final next = (watchCount(featureKey) + 1).clamp(0, requiredWatches);
    await _storage.setInt('$_prefix$featureKey', next);
    notifyListeners();
    return next >= requiredWatches;
  }
}
