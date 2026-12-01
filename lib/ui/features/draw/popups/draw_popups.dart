import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../data/ads/ad_manager.dart';
import '../../../../data/ads/reward_unlock_service.dart';
import '../../../../data/services/app_prefs.dart';
import '../../../../data/services/app_review_service.dart';
import '../../../../domain/models/beats.dart';
import '../../../../domain/models/brush.dart';
import '../../../../domain/models/drawing_background.dart';
import '../../../../domain/models/scale.dart';
import '../../../../l10n/l10n_extensions.dart';
import '../../../core/app_theme.dart';
import '../../../core/reward_unlock_dialog.dart';
import '../draw_view_model.dart';

class DrawPopups {
  const DrawPopups._();

  static Future<void> showDrawType(BuildContext context, DrawViewModel vm) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final l10n = context.l10n;
          final pixel = vm.project.showFilledCells;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _grabHandle(),
                  Text(
                    l10n.drawTypeTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _modeCard(
                          title: l10n.modeLine,
                          subtitle: l10n.lineSubtitle,
                          icon: Icons.gesture_rounded,
                          selected: !pixel,
                          onTap: () {
                            vm.setPixelMode(false);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _modeCard(
                          title: l10n.modePixel,
                          subtitle: l10n.pixelSubtitle,
                          icon: Icons.grid_view_rounded,
                          selected: pixel,
                          onTap: () {
                            vm.setPixelMode(true);
                            Navigator.pop(context);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<void> showBeats(BuildContext context, DrawViewModel vm) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final l10n = context.l10n;
          final b = vm.project.beats;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _grabHandle(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.backingBeatsTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      if (b.any)
                        TextButton(
                          onPressed: () => vm.setBeats(const Beats()),
                          child: Text(l10n.clearAll),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _beatPill(
                          label: l10n.beatDrumKit,
                          icon: Icons.music_note_rounded,
                          active: b.drum,
                          onTap: () => vm.setBeats(b.withDrum(!b.drum)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _beatPill(
                          label: l10n.beatBass,
                          icon: Icons.graphic_eq_rounded,
                          active: b.bass,
                          onTap: () => vm.setBeats(b.copyWith(bass: !b.bass)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _beatPill(
                          label: l10n.beatArpeggio,
                          icon: Icons.auto_awesome_rounded,
                          active: b.arpeggio,
                          onTap: () =>
                              vm.setBeats(b.copyWith(arpeggio: !b.arpeggio)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.drumLayers,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _smallBeatChip(
                        l10n.drumKick,
                        b.kick,
                        () => vm.setBeats(b.copyWith(kick: !b.kick)),
                      ),
                      _smallBeatChip(
                        l10n.drumSnare,
                        b.snare,
                        () => vm.setBeats(b.copyWith(snare: !b.snare)),
                      ),
                      _smallBeatChip(
                        l10n.drumClap,
                        b.clap,
                        () => vm.setBeats(b.copyWith(clap: !b.clap)),
                      ),
                      _smallBeatChip(
                        l10n.drumHiHat,
                        b.hiHat,
                        () => vm.setBeats(b.copyWith(hiHat: !b.hiHat)),
                      ),
                      _smallBeatChip(
                        l10n.drumHiHatEighths,
                        b.hiHat && b.hiHatEighths,
                        () => vm.setBeats(
                          b.copyWith(
                            hiHat: true,
                            hiHatEighths: !b.hiHatEighths,
                          ),
                        ),
                      ),
                      _smallBeatChip(
                        l10n.drumOpenHat,
                        b.openHat,
                        () => vm.setBeats(b.copyWith(openHat: !b.openHat)),
                      ),
                      _smallBeatChip(
                        l10n.drumTom,
                        b.tom,
                        () => vm.setBeats(b.copyWith(tom: !b.tom)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<void> showKeyPicker(BuildContext context, DrawViewModel vm) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final l10n = context.l10n;
          final current = vm.project.rootMidi;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _grabHandle(),
                  Text(
                    l10n.keyTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: kKeyNames.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.7,
                    ),
                    itemBuilder: (context, idx) {
                      final midi = 48 + idx;
                      final selected = current == midi;
                      return GestureDetector(
                        onTap: () {
                          vm.setRootMidi(midi);
                          Navigator.pop(context);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : AppColors.surfaceAlt,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.stroke,
                            ),
                          ),
                          child: Text(
                            kKeyNames[idx],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: selected ? Colors.white : AppColors.ink,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<void> showScalePicker(BuildContext context, DrawViewModel vm) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final l10n = context.l10n;
          final current = vm.project.scale;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _grabHandle(),
                  Text(
                    l10n.musicalScaleTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: MusicalScale.values.map((scale) {
                      final selected = scale == current;
                      return ChoiceChip(
                        label: Text(scale.localizedLabel(l10n)),
                        selected: selected,
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.surfaceAlt,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : AppColors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) {
                          vm.setScale(scale);
                          Navigator.pop(context);
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<void> showBrushSizePicker(
    BuildContext context,
    DrawViewModel vm,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final l10n = context.l10n;
          final current = vm.project.selectedBrushSize;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _grabHandle(),
                  Text(
                    l10n.strokeSizeTitle,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: BrushSize.values.map((size) {
                      final selected = size == current;
                      final dotSize = (6.0 + size.scale * 9.0).clamp(8.0, 28.0);
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            vm.selectBrushSize(size);
                            Navigator.pop(context);
                          },
                          child: Column(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? AppColors.primarySoft
                                      : AppColors.brushTray,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: selected
                                        ? AppColors.primary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Container(
                                  width: dotSize,
                                  height: dotSize,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? AppColors.primary
                                        : AppColors.ink,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                size.localizedLabel(l10n),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: selected
                                      ? AppColors.primary
                                      : AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Future<void> showBackgroundPicker(
    BuildContext context,
    DrawViewModel vm, {
    required AdManager adManager,
    required RewardUnlockService unlockService,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _BackgroundSheet(
        vm: vm,
        adManager: adManager,
        unlockService: unlockService,
      ),
    );
  }

  static Future<void> showExportDialog(
    BuildContext context,
    DrawViewModel vm, {
    required AdManager adManager,
    required AppPrefs prefs,
  }) {
    final reviewService = AppReviewService(storage: prefs.raw);
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final l10n = context.l10n;
          final hasContent =
              !vm.project.isEmpty || vm.project.beats.any;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _grabHandle(),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/ui/ic_banner_export.png',
                        width: 44,
                        height: 44,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.exportSheetTitle,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink,
                              ),
                            ),
                            Text(
                              l10n.exportSheetSubtitle,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (vm.isExporting)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  else ...[
                    _exportOptionTile(
                      icon: Icons.audiotrack_rounded,
                      color: AppColors.primary,
                      title: l10n.exportWavTitle,
                      subtitle: l10n.exportWavSubtitle,
                      enabled: hasContent,
                      onTap: () async {
                        final rec = await vm.exportWav();
                        if (!sheetCtx.mounted) return;
                        Navigator.pop(sheetCtx);
                        _showExportSuccessSnack(context, rec.file, 'WAV');
                        final adShown =
                            await adManager.showInterstitialIfAllowed();
                        if (!adShown) {
                          unawaited(
                            reviewService.recordPositiveActionAndMaybePrompt(),
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    _exportOptionTile(
                      icon: Icons.piano_rounded,
                      color: const Color(0xFF8386F4),
                      title: l10n.exportMidiTitle,
                      subtitle: l10n.exportMidiSubtitle,
                      enabled: hasContent,
                      onTap: () async {
                        final rec = await vm.exportMidi();
                        if (!sheetCtx.mounted) return;
                        Navigator.pop(sheetCtx);
                        _showExportSuccessSnack(context, rec.file, 'MIDI');
                        final adShown =
                            await adManager.showInterstitialIfAllowed();
                        if (!adShown) {
                          unawaited(
                            reviewService.recordPositiveActionAndMaybePrompt(),
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    _exportOptionTile(
                      icon: Icons.save_rounded,
                      color: const Color(0xFFEB9C0A),
                      title: l10n.saveDraftTitle,
                      subtitle: l10n.saveDraftSubtitle,
                      enabled: true,
                      onTap: () async {
                        await vm.saveDraft();
                        if (!sheetCtx.mounted) return;
                        Navigator.pop(sheetCtx);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(l10n.projectSaved)),
                        );
                        unawaited(
                          reviewService.recordPositiveActionAndMaybePrompt(),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static void _showExportSuccessSnack(
    BuildContext context,
    File file,
    String label,
  ) {
    final l10n = context.l10n;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.exportedToLibrary(label)),
        action: SnackBarAction(
          label: l10n.share,
          onPressed: () {
            SharePlus.instance.share(
              ShareParams(files: [XFile(file.path)]),
            );
          },
        ),
      ),
    );
  }

  static Future<bool> showClearConfirm(BuildContext context) async {
    final l10n = context.l10n;
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          l10n.refreshDrawingTitle,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: AppColors.ink,
          ),
        ),
        content: Text(
          l10n.refreshDrawingBody,
          style: const TextStyle(color: AppColors.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.keepIt),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.clear),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static Future<bool> showExitConfirm(BuildContext context) async {
    final l10n = context.l10n;
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Image.asset(
              'assets/images/ui/ic_banner_exit_project.png',
              width: 36,
              height: 36,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.exitProjectTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        ),
        content: Text(
          l10n.exitProjectBody,
          style: const TextStyle(color: AppColors.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.stay),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.saveAndExit),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static Widget _grabHandle() {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: AppColors.stroke,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  static Widget _modeCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primarySoft : AppColors.surfaceAlt,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.stroke,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _beatPill({
    required String label,
    required IconData icon,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : AppColors.surfaceAlt,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.stroke,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: active ? Colors.white : AppColors.ink, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: active ? Colors.white : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _smallBeatChip(String label, bool active, VoidCallback onTap) {
    return FilterChip(
      label: Text(label),
      selected: active,
      selectedColor: AppColors.primarySoft,
      checkmarkColor: AppColors.primary,
      side: BorderSide(
        color: active ? AppColors.primary : AppColors.stroke,
      ),
      labelStyle: TextStyle(
        color: active ? AppColors.ink : AppColors.muted,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => onTap(),
    );
  }

  static Widget _exportOptionTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return Opacity(
      opacity: enabled ? 1.0 : 0.45,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surfaceAlt,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.stroke),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _BackgroundSheet extends StatefulWidget {
  const _BackgroundSheet({
    required this.vm,
    required this.adManager,
    required this.unlockService,
  });

  final DrawViewModel vm;
  final AdManager adManager;
  final RewardUnlockService unlockService;

  @override
  State<_BackgroundSheet> createState() => _BackgroundSheetState();
}

class _BackgroundSheetState extends State<_BackgroundSheet> {
  int _tab = 0; // 0 = Color, 1 = Gradient, 2 = Photo

  static const _solidColors = [
    0xFFFFFFFF,
    0xFFFFF9F0,
    0xFFFFF1F3,
    0xFFE6FAF7,
    0xFFE3F2FD,
    0xFFF3E5F5,
    0xFFFFFDE7,
    0xFFE8F5E9,
    0xFF1F1D36,
    0xFF1A252F,
  ];

  static const _gradients = [
    (0xFFE3F7FF, 0xFFFFF5E4, false),
    (0xFFFFD6E8, 0xFFE3F2FD, false),
    (0xFFD4FC79, 0xFF96E6A1, false),
    (0xFFFFECD2, 0xFFFCB69F, false),
    (0xFFA1C4FD, 0xFFC2E9FB, true),
    (0xFF2B1055, 0xFF7597DE, true),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final vm = widget.vm;
    return ListenableBuilder(
      listenable: Listenable.merge([vm, widget.unlockService]),
      builder: (context, _) {
        final bg = vm.project.background;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawPopups._grabHandle(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.canvasBackgroundTitle,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => vm.setBackground(null),
                      child: Text(l10n.noBackground),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SegmentedButton<int>(
                  segments: [
                    ButtonSegment(value: 0, label: Text(l10n.bgTabColor)),
                    ButtonSegment(value: 1, label: Text(l10n.bgTabGradient)),
                    ButtonSegment(value: 2, label: Text(l10n.bgTabPhoto)),
                  ],
                  selected: {_tab},
                  onSelectionChanged: (s) => setState(() => _tab = s.first),
                ),
                const SizedBox(height: 14),
                if (_tab == 0)
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _solidColors.map((c) {
                      final active =
                          bg is SolidColorBackground && bg.colorValue == c;
                      return GestureDetector(
                        onTap: () => vm.setBackground(
                          SolidColorBackground(
                            colorValue: c,
                            opacity: bg?.opacity ?? 1.0,
                          ),
                        ),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Color(c),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: active
                                  ? AppColors.primary
                                  : AppColors.stroke,
                              width: active ? 3 : 1.5,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  )
                else if (_tab == 1)
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _gradients.map((g) {
                      return GestureDetector(
                        onTap: () => vm.setBackground(
                          GradientBackground(
                            startColorValue: g.$1,
                            endColorValue: g.$2,
                            radial: g.$3,
                            opacity: bg?.opacity ?? 1.0,
                          ),
                        ),
                        child: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.stroke),
                            gradient: g.$3
                                ? RadialGradient(
                                    colors: [Color(g.$1), Color(g.$2)],
                                  )
                                : LinearGradient(
                                    colors: [Color(g.$1), Color(g.$2)],
                                  ),
                          ),
                        ),
                      );
                    }).toList(),
                  )
                else
                  SizedBox(
                    height: 190,
                    child: GridView.builder(
                      itemCount: DrawingBackground.builtInAssetPhotos.length + 1,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemBuilder: (context, idx) {
                        if (idx == 0) {
                          return GestureDetector(
                            onTap: () async {
                              final picker = ImagePicker();
                              final picked = await picker.pickImage(
                                source: ImageSource.gallery,
                              );
                              if (picked != null) {
                                await vm.setLocalBackgroundFile(File(picked.path));
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: AppColors.surfaceAlt,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.stroke),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.add_photo_alternate_rounded,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.gallery,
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
                            ),
                          );
                        }
                        final path =
                            DrawingBackground.builtInAssetPhotos[idx - 1];
                        final locked =
                            widget.unlockService.isBackgroundLocked(path);
                        final active =
                            bg is AssetPhotoBackground && bg.path == path;
                        return GestureDetector(
                          onTap: () async {
                            if (locked) {
                              final ok = await RewardUnlockSheet.show(
                                context: context,
                                featureKey:
                                    RewardUnlockService.backgroundFeatureKey(
                                  path,
                                ),
                                featureTitle: l10n.backgroundNumber(idx),
                                adManager: widget.adManager,
                                unlockService: widget.unlockService,
                              );
                              if (!ok || !mounted) return;
                            }
                            await vm.setBackground(
                              AssetPhotoBackground(
                                path: path,
                                opacity: bg?.opacity ?? 0.65,
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.stroke,
                                width: active ? 2.5 : 1,
                              ),
                            ),
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    'assets/$path',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                if (locked)
                                  PositionedDirectional(
                                    top: 4,
                                    end: 4,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(
                                        color: AppColors.black,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.lock_rounded,
                                        size: 11,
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
                if (bg != null) ...[
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Text(
                        l10n.opacity,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.muted,
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          value: bg.opacity,
                          min: 0.1,
                          max: 1.0,
                          onChanged: vm.setBackgroundOpacity,
                        ),
                      ),
                      Text(
                        '${(bg.opacity * 100).round()}%',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
