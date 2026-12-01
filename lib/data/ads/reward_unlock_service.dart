import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/models/instrument.dart';
import 'ad_config.dart';

/// Feature unlock service.
/// All 13 instruments, 8 starter templates, and 15 canvas backgrounds are
/// unlocked out-of-the-box so every advertised feature works 100% offline.
class RewardUnlockService extends ChangeNotifier {
  RewardUnlockService({
    required SharedPreferences storage,
    Set<Instrument>? customLockedInstruments,
    Set<String>? customLockedTemplateIds,
    Set<String>? customLockedBackgroundPaths,
  })  : _storage = storage,
        _lockedInstruments = customLockedInstruments ?? lockedInstruments,
        _lockedTemplateIds = customLockedTemplateIds ?? lockedTemplateIds,
        _lockedBackgroundPaths =
            customLockedBackgroundPaths ?? lockedBackgroundPaths;

  static const _prefix = 'reward_unlock_watches_';

  final SharedPreferences _storage;
  final Set<Instrument> _lockedInstruments;
  final Set<String> _lockedTemplateIds;
  final Set<String> _lockedBackgroundPaths;

  /// All instruments unlocked by default to match offline App Store metadata.
  static const Set<Instrument> lockedInstruments = {};

  /// All starter templates unlocked by default to match offline App Store metadata.
  static const Set<String> lockedTemplateIds = {};

  /// All built-in canvas backgrounds unlocked by default.
  static const Set<String> lockedBackgroundPaths = {};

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
    if (!_lockedInstruments.contains(inst)) return false;
    return !isFeatureUnlocked(instrumentFeatureKey(inst));
  }

  bool isTemplateLocked(String tplId) {
    if (!_lockedTemplateIds.contains(tplId)) return false;
    return !isFeatureUnlocked(templateFeatureKey(tplId));
  }

  bool isBackgroundLocked(String path) {
    if (!_lockedBackgroundPaths.contains(path)) return false;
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
