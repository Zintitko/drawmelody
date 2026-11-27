import 'package:flutter/material.dart';

import '../../../data/ads/ad_manager.dart';
import '../../../data/ads/reward_unlock_service.dart';
import '../../../data/repositories/project_repository.dart';
import '../../../data/services/app_prefs.dart';
import '../../../domain/models/brush.dart';
import '../../../domain/models/instrument.dart';
import '../../../domain/models/project.dart';
import '../../../domain/models/scale.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../../core/reward_unlock_dialog.dart';
import '../../core/smart_banner_ad.dart';
import 'draw_canvas.dart';
import 'draw_view_model.dart';
import 'popups/draw_popups.dart';

class DrawScreen extends StatefulWidget {
  const DrawScreen({
    super.key,
    required this.initialProject,
    required this.repository,
    required this.prefs,
    required this.adManager,
    required this.unlockService,
  });

  final Project initialProject;
  final ProjectRepository repository;
  final AppPrefs prefs;
  final AdManager adManager;
  final RewardUnlockService unlockService;

  @override
  State<DrawScreen> createState() => _DrawScreenState();
}

class _DrawScreenState extends State<DrawScreen> {
  late final DrawViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = DrawViewModel(
      initialProject: widget.initialProject,
      repository: widget.repository,
      prefs: widget.prefs,
    );
  }

  @override
  void dispose() {
    _vm.dispose();
    super.dispose();
  }

  Future<void> _handleBack() async {
    _vm.stopPlayback();
    if (_vm.isDirty && !_vm.project.isEmpty) {
      final confirm = await DrawPopups.showExitConfirm(context);
      if (!confirm) return;
      await _vm.saveDraft();
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
        backgroundColor: AppColors.drawBg,
        body: SafeArea(
          bottom: false,
          child: ListenableBuilder(
            listenable: Listenable.merge([_vm, widget.unlockService]),
            builder: (context, _) {
              final p = _vm.project;
              return Column(
                children: [
                  // Top header bar (Back | LineBoil + Grid | Export)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                    child: SizedBox(
                      height: 38,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: IconButton(
                              onPressed: _handleBack,
                              icon: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: 22,
                                color: AppColors.ink,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 36,
                                minHeight: 36,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _headerToggle(
                                icon: Icons.waves_rounded,
                                active: _vm.lineBoil,
                                tooltip: _vm.lineBoil
                                    ? l10n.wobblyLinesOn
                                    : l10n.wobblyLinesOff,
                                onTap: _vm.toggleLineBoil,
                              ),
                              const SizedBox(width: 6),
                              _headerToggle(
                                icon: Icons.grid_4x4_rounded,
                                active: _vm.showGrid,
                                tooltip: _vm.showGrid ? l10n.gridOn : l10n.gridOff,
                                onTap: _vm.toggleGrid,
                              ),
                            ],
                          ),
                          Align(
                            alignment: AlignmentDirectional.centerEnd,
                            child: GestureDetector(
                              onTap: () => DrawPopups.showExportDialog(
                                context,
                                _vm,
                                adManager: widget.adManager,
                                prefs: widget.prefs,
                              ),
                              child: Container(
                                height: 36,
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: AppColors.black,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      l10n.exportButton,
                                      style: const TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Controls row (Reset | DrawType, Beats, Key, Scale, Background)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                    child: Row(
                      children: [
                        _toolCardButton(
                          width: 46,
                          height: 46,
                          onTap: () async {
                            if (p.strokes.isEmpty) return;
                            if (await DrawPopups.showClearConfirm(context)) {
                              _vm.clearDrawing();
                            }
                          },
                          child: const Icon(
                            Icons.refresh_rounded,
                            color: AppColors.black,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            height: 46,
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.cardStroke),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _settingToolIcon(
                                  icon: p.showFilledCells
                                      ? Icons.grid_view_rounded
                                      : Icons.gesture_rounded,
                                  hasDot: p.showFilledCells,
                                  tooltip: l10n.drawTypeTitle,
                                  onTap: () =>
                                      DrawPopups.showDrawType(context, _vm),
                                ),
                                _settingToolIcon(
                                  icon: Icons.album_rounded,
                                  hasDot: p.beats.any,
                                  tooltip: l10n.backingBeatsTitle,
                                  onTap: () =>
                                      DrawPopups.showBeats(context, _vm),
                                ),
                                _settingToolText(
                                  text: keyNameForMidi(p.rootMidi),
                                  hasDot: p.rootMidi != Project.defaultRootMidi,
                                  tooltip: l10n.keyTitle,
                                  onTap: () =>
                                      DrawPopups.showKeyPicker(context, _vm),
                                ),
                                _settingToolIcon(
                                  icon: Icons.music_note_rounded,
                                  hasDot: p.scale != MusicalScale.pentatonic,
                                  tooltip: l10n.scaleTooltip(
                                    p.scale.localizedLabel(l10n),
                                  ),
                                  onTap: () =>
                                      DrawPopups.showScalePicker(context, _vm),
                                ),
                                _settingToolIcon(
                                  icon: Icons.image_outlined,
                                  hasDot: p.background != null,
                                  tooltip: l10n.backgroundTitle,
                                  onTap: () => DrawPopups.showBackgroundPicker(
                                    context,
                                    _vm,
                                    adManager: widget.adManager,
                                    unlockService: widget.unlockService,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Canvas Card (musical time flows LTR even in RTL locales)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: DrawCanvasWidget(viewModel: _vm),
                      ),
                    ),
                  ),

                  // Bottom Dock Card
                  Container(
                    margin: const EdgeInsets.all(12),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0A000000),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Row 1: Undo | Redo | BPM Slider | Play/Pause
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            children: [
                              _historyIcon(
                                icon: Icons.undo_rounded,
                                enabled: _vm.canUndo,
                                onTap: _vm.undo,
                              ),
                              const SizedBox(width: 4),
                              _historyIcon(
                                icon: Icons.redo_rounded,
                                enabled: _vm.canRedo,
                                onTap: _vm.redo,
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.slow_motion_video_rounded,
                                size: 17,
                                color: AppColors.muted,
                              ),
                              Expanded(
                                child: Slider(
                                  value: p.bpm,
                                  min: Project.minBpm,
                                  max: Project.maxBpm,
                                  onChanged: _vm.setBpm,
                                ),
                              ),
                              Text(
                                '${p.bpm.round()}',
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.muted,
                                ),
                              ),
                              const SizedBox(width: 10),
                              GestureDetector(
                                onTap: _vm.togglePlay,
                                child: Container(
                                  width: 56,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        AppColors.playTop,
                                        AppColors.playBottom,
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: AppColors.primary,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Icon(
                                    _vm.isPlaying
                                        ? Icons.pause_rounded
                                        : Icons.play_arrow_rounded,
                                    color: Colors.white,
                                    size: 26,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Row 2: 13 Instrument Chips
                        SizedBox(
                          height: 50,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            itemCount: Instrument.chipOrder.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 8),
                            itemBuilder: (context, idx) {
                              final inst = Instrument.chipOrder[idx];
                              final instLabel = inst.localizedLabel(l10n);
                              final locked = widget.unlockService
                                  .isInstrumentLocked(inst);
                              final selected = p.selectedInstrument == inst &&
                                  p.selectedTool == Tool.brush;
                              return Tooltip(
                                message: locked
                                    ? l10n.watchAdsToUnlockTooltip(
                                        instLabel,
                                        widget.unlockService.requiredWatches,
                                      )
                                    : instLabel,
                                child: GestureDetector(
                                  onTap: () async {
                                    if (locked) {
                                      _vm.stopPlayback();
                                      final ok = await RewardUnlockSheet.show(
                                        context: context,
                                        featureKey: RewardUnlockService
                                            .instrumentFeatureKey(inst),
                                        featureTitle: instLabel,
                                        adManager: widget.adManager,
                                        unlockService: widget.unlockService,
                                      );
                                      if (!ok || !mounted) return;
                                    }
                                    _vm.selectInstrument(inst);
                                  },
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Container(
                                        width: 48,
                                        height: 48,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: selected
                                              ? Border.all(
                                                  color: inst.color,
                                                  width: 2.2,
                                                )
                                              : null,
                                        ),
                                        child: Container(
                                          width: 40,
                                          height: 40,
                                          padding: const EdgeInsets.all(7),
                                          decoration: BoxDecoration(
                                            color: inst.color,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.black
                                                  .withValues(alpha: 0.08),
                                            ),
                                          ),
                                          child: Image.asset(
                                            inst.iconAsset,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      if (locked)
                                        PositionedDirectional(
                                          top: 2,
                                          end: 2,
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
                        ),

                        const SizedBox(height: 12),

                        // Row 3: Brushes + Eraser + Stroke Size
                        Container(
                          height: 48,
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            color: AppColors.brushTray,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              ...BrushType.values.map((brush) {
                                final selected = p.selectedTool == Tool.brush &&
                                    p.selectedBrush == brush;
                                return _brushItem(
                                  asset: brush.iconAsset,
                                  tooltip: brush.localizedLabel(l10n),
                                  selected: selected,
                                  onTap: () => _vm.selectBrush(brush),
                                );
                              }),
                              _brushItem(
                                asset:
                                    'assets/images/brushes/img_dm_brush_eraser.png',
                                tooltip: l10n.eraser,
                                selected: p.selectedTool == Tool.eraser,
                                onTap: _vm.selectEraser,
                              ),
                              Tooltip(
                                message: l10n.strokeSizeTooltip(
                                  p.selectedBrushSize.localizedLabel(l10n),
                                ),
                                child: GestureDetector(
                                  onTap: () => DrawPopups.showBrushSizePicker(
                                    context,
                                    _vm,
                                  ),
                                  child: Container(
                                    width: 38,
                                    height: 38,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Container(
                                      width: (6 + p.selectedBrushSize.scale * 5)
                                          .clamp(7, 18),
                                      height: (6 + p.selectedBrushSize.scale * 5)
                                          .clamp(7, 18),
                                      decoration: const BoxDecoration(
                                        color: AppColors.black,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SmartBannerAd(adManager: widget.adManager),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _headerToggle({
    required IconData icon,
    required bool active,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: active ? AppColors.primarySoft : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? AppColors.primary : AppColors.cardStroke,
            ),
          ),
          child: Icon(
            icon,
            size: 20,
            color: active ? AppColors.primary : AppColors.muted,
          ),
        ),
      ),
    );
  }

  Widget _toolCardButton({
    required double width,
    required double height,
    required VoidCallback onTap,
    required Widget child,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardStroke),
        ),
        child: child,
      ),
    );
  }

  Widget _settingToolIcon({
    required IconData icon,
    required bool hasDot,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 40,
          height: 38,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 22, color: AppColors.black),
              if (hasDot)
                PositionedDirectional(
                  top: 4,
                  end: 4,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.danger,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _settingToolText({
    required String text,
    required bool hasDot,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 40,
          height: 38,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(
                text,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              if (hasDot)
                PositionedDirectional(
                  top: 4,
                  end: 4,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      color: AppColors.danger,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _historyIcon({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.surfaceAlt,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 20,
          color: enabled ? AppColors.ink : AppColors.trackOff,
        ),
      ),
    );
  }

  Widget _brushItem({
    required String asset,
    required String tooltip,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          width: 38,
          height: 38,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: selected
                ? Border.all(color: AppColors.primary, width: 1.5)
                : null,
          ),
          child: Image.asset(asset, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
