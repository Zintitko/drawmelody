import 'package:flutter/material.dart';

import '../../data/ads/ad_manager.dart';
import '../../data/ads/reward_unlock_service.dart';
import '../../l10n/l10n_extensions.dart';
import 'app_theme.dart';

/// Policy-compliant opt-in modal for unlocking a bonus feature permanently by
/// watching 3 rewarded videos.
/// - Never forces a rewarded ad without explicit user tap.
/// - Clearly displays exact progress (e.g. 1/3) and never incentivizes clicks.
/// - Credits progress ONLY after the SDK's verified reward callback.
class RewardUnlockSheet extends StatefulWidget {
  const RewardUnlockSheet({
    super.key,
    required this.featureKey,
    required this.featureTitle,
    required this.adManager,
    required this.unlockService,
  });

  final String featureKey;
  final String featureTitle;
  final AdManager adManager;
  final RewardUnlockService unlockService;

  static Future<bool> show({
    required BuildContext context,
    required String featureKey,
    required String featureTitle,
    required AdManager adManager,
    required RewardUnlockService unlockService,
  }) async {
    if (unlockService.isFeatureUnlocked(featureKey)) return true;
    final result = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => RewardUnlockSheet(
        featureKey: featureKey,
        featureTitle: featureTitle,
        adManager: adManager,
        unlockService: unlockService,
      ),
    );
    return result ?? unlockService.isFeatureUnlocked(featureKey);
  }

  @override
  State<RewardUnlockSheet> createState() => _RewardUnlockSheetState();
}

class _RewardUnlockSheetState extends State<RewardUnlockSheet> {
  bool _loadingAd = false;
  String? _statusMessage;

  Future<void> _watchAd() async {
    if (_loadingAd) return;
    final l10n = context.l10n;
    setState(() {
      _loadingAd = true;
      _statusMessage = null;
    });

    final earned = await widget.adManager.showRewardedAd();
    if (!mounted) return;

    if (!earned) {
      setState(() {
        _loadingAd = false;
        _statusMessage = widget.adManager.isSupportedPlatform
            ? l10n.rewardWatchFullVideo
            : l10n.rewardMobileOnly;
      });
      return;
    }

    final unlocked =
        await widget.unlockService.recordVerifiedReward(widget.featureKey);
    if (!mounted) return;

    setState(() => _loadingAd = false);
    if (unlocked) {
      Navigator.pop(context, true);
    } else {
      final rem = widget.unlockService.remainingWatches(widget.featureKey);
      setState(() {
        _statusMessage = l10n.rewardVideosRemaining(rem);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: widget.unlockService,
      builder: (context, _) {
        final watched = widget.unlockService.watchCount(widget.featureKey);
        final total = widget.unlockService.requiredWatches;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: AppColors.stroke,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    color: AppColors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_open_rounded,
                    color: AppColors.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.unlockFeatureTitle(widget.featureTitle),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.unlockFeatureBody(total, watched, widget.featureTitle),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: AppColors.muted,
                  ),
                ),
                const SizedBox(height: 16),

                // 3-step visual progress tracker
                Row(
                  children: List.generate(total, (idx) {
                    final done = idx < watched;
                    return Expanded(
                      child: Container(
                        height: 8,
                        margin: EdgeInsetsDirectional.only(
                          start: idx == 0 ? 0 : 4,
                          end: idx == total - 1 ? 0 : 4,
                        ),
                        decoration: BoxDecoration(
                          color: done ? AppColors.primary : AppColors.track,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.watchedProgress(watched, total),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),

                if (_statusMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    _statusMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.paywallAccent,
                    ),
                  ),
                ],

                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _loadingAd ? null : _watchAd,
                    icon: _loadingAd
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.play_circle_outline_rounded),
                    label: Text(
                      _loadingAd
                          ? l10n.loadingAd
                          : l10n.watchShortVideoProgress(watched, total),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(
                    l10n.notNow,
                    style: const TextStyle(color: AppColors.muted),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
