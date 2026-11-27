import 'dart:async';

import 'package:flutter/material.dart';

import '../../../data/ads/ad_manager.dart';
import '../../../data/ads/reward_unlock_service.dart';
import '../../../data/repositories/project_repository.dart';
import '../../../data/services/app_prefs.dart';
import '../../../data/services/built_in_templates.dart';
import '../../../domain/models/instrument.dart';
import '../../../domain/models/project.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../../core/reward_unlock_dialog.dart';
import '../../core/smart_banner_ad.dart';
import '../draw/draw_screen.dart';
import '../home/home_tab.dart';
import '../library/library_tab.dart';
import '../setting/setting_tab.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
    required this.prefs,
    required this.repository,
    required this.adManager,
    required this.unlockService,
  });

  final AppPrefs prefs;
  final ProjectRepository repository;
  final AdManager adManager;
  final RewardUnlockService unlockService;

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tabIndex = 0;
  int _refreshTick = 0;

  Future<void> _openDraw(Project project) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DrawScreen(
          initialProject: project,
          repository: widget.repository,
          prefs: widget.prefs,
          adManager: widget.adManager,
          unlockService: widget.unlockService,
        ),
      ),
    );
    if (changed == true && mounted) {
      setState(() => _refreshTick++);
      unawaited(widget.adManager.showInterstitialIfAllowed());
    }
  }

  Future<void> _handleOpenTemplate(MelodyTemplate tpl) async {
    final l10n = context.l10n;
    if (widget.unlockService.isTemplateLocked(tpl.id)) {
      final unlocked = await RewardUnlockSheet.show(
        context: context,
        featureKey: RewardUnlockService.templateFeatureKey(tpl.id),
        featureTitle: tpl.localizedTitle(l10n),
        adManager: widget.adManager,
        unlockService: widget.unlockService,
      );
      if (!unlocked || !mounted) return;
    }
    await _openDraw(widget.repository.cloneFromTemplate(tpl.project));
  }

  Future<void> _openNewDrawSheet({required bool initialPixelMode}) async {
    bool pixelMode = initialPixelMode;
    Instrument selected = Instrument.softKey;

    final result = await showModalBottomSheet<Project>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final l10n = ctx.l10n;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: AppColors.stroke,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Text(
                    l10n.newMelodyTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.newMelodySubtitle,
                    style: const TextStyle(fontSize: 13, color: AppColors.muted),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: AppColors.track,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _segButton(
                            label: l10n.modeLine,
                            active: !pixelMode,
                            onTap: () => setSheetState(() => pixelMode = false),
                          ),
                        ),
                        Expanded(
                          child: _segButton(
                            label: l10n.modePixel,
                            active: pixelMode,
                            onTap: () => setSheetState(() => pixelMode = true),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 8,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.95,
                    ),
                    itemBuilder: (context, idx) {
                      final inst = Instrument.chipOrder[idx];
                      final instLabel = inst.localizedLabel(l10n);
                      final isLocked =
                          widget.unlockService.isInstrumentLocked(inst);
                      final isSel = selected == inst;
                      return GestureDetector(
                        onTap: () async {
                          if (isLocked) {
                            final ok = await RewardUnlockSheet.show(
                              context: ctx,
                              featureKey:
                                  RewardUnlockService.instrumentFeatureKey(inst),
                              featureTitle: instLabel,
                              adManager: widget.adManager,
                              unlockService: widget.unlockService,
                            );
                            if (!ok || !ctx.mounted) return;
                          }
                          setSheetState(() => selected = inst);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSel
                                ? inst.color.withValues(alpha: 0.16)
                                : AppColors.surfaceAlt,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSel ? inst.color : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 38,
                                    height: 38,
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: inst.color,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(inst.iconAsset),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    instLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.ink,
                                    ),
                                  ),
                                ],
                              ),
                              if (isLocked)
                                PositionedDirectional(
                                  top: 4,
                                  end: 4,
                                  child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: const BoxDecoration(
                                      color: AppColors.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.lock_rounded,
                                      size: 10,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(
                          ctx,
                          widget.repository.createNewProject(
                            instrument: selected,
                            pixelMode: pixelMode,
                          ),
                        );
                      },
                      child: Text(
                        l10n.startDrawing,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    if (result != null) {
      await _openDraw(result);
    }
  }

  Widget _segButton({
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: active
              ? const [
                  BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: active ? AppColors.ink : AppColors.muted,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final titles = [
      l10n.appShortName,
      l10n.tabLibrary,
      l10n.tabDrafts,
      l10n.tabSettings,
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Column(
                    children: [
                      // Top Header Bar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                titles[_tabIndex],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: IndexedStack(
                          index: _tabIndex,
                          children: [
                            HomeTab(
                              unlockService: widget.unlockService,
                              onStartLine: () =>
                                  _openNewDrawSheet(initialPixelMode: false),
                              onStartPixel: () =>
                                  _openNewDrawSheet(initialPixelMode: true),
                              onOpenTemplate: _handleOpenTemplate,
                            ),
                            LibraryTab(
                              repository: widget.repository,
                              refreshTick: _refreshTick,
                            ),
                            DraftsTab(
                              repository: widget.repository,
                              refreshTick: _refreshTick,
                              onOpenDraft: _openDraw,
                            ),
                            SettingTab(prefs: widget.prefs),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Floating Pill Bottom Navigation Bar
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(48),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x18000000),
                            blurRadius: 16,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          _navItem(0, Icons.home_rounded, l10n.tabHome),
                          _navItem(
                            1,
                            Icons.library_music_rounded,
                            l10n.tabLibrary,
                          ),
                          _navItem(2, Icons.edit_note_rounded, l10n.tabDrafts),
                          _navItem(3, Icons.settings_rounded, l10n.tabSettings),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SmartBannerAd(adManager: widget.adManager),
          ],
        ),
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final active = _tabIndex == index;
    final color = active ? AppColors.primary : AppColors.secondary;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tabIndex = index),
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
