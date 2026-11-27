import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../../data/repositories/project_repository.dart';
import '../../../domain/models/project.dart';
import '../../../domain/models/scale.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../../core/canvas_renderer.dart';

class LibraryTab extends StatefulWidget {
  const LibraryTab({
    super.key,
    required this.repository,
    required this.refreshTick,
  });

  final ProjectRepository repository;
  final int refreshTick;

  @override
  State<LibraryTab> createState() => _LibraryTabState();
}

class _LibraryTabState extends State<LibraryTab> {
  List<ExportRecord> _exports = const [];
  bool _loading = true;
  int _filter = 0; // 0 = All, 1 = WAV, 2 = MIDI

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant LibraryTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick) {
      _load();
    }
  }

  Future<void> _load() async {
    final items = await widget.repository.loadExports();
    if (!mounted) return;
    setState(() {
      _exports = items;
      _loading = false;
    });
  }

  List<ExportRecord> get _filtered {
    if (_filter == 1) {
      return _exports.where((e) => e.kind == ExportKind.wav).toList();
    }
    if (_filter == 2) {
      return _exports.where((e) => e.kind == ExportKind.midi).toList();
    }
    return _exports;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = _filtered;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
          child: Row(
            children: [
              _chip(l10n.filterAll, 0),
              const SizedBox(width: 8),
              _chip(l10n.filterAudioWav, 1),
              const SizedBox(width: 8),
              _chip(l10n.filterMidi, 2),
              const Spacer(),
              Text(
                l10n.itemsCount(items.length),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _loading
              ? const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                )
              : items.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.library_music_outlined,
                              size: 56,
                              color: AppColors.secondary,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.noExportsTitle,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.noExportsBody,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: AppColors.muted),
                            ),
                          ],
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(14, 6, 14, 110),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, idx) {
                        final rec = items[idx];
                        final isWav = rec.kind == ExportKind.wav;
                        final kb = (rec.sizeBytes / 1024).toStringAsFixed(1);
                        return Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.stroke),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: (isWav
                                          ? AppColors.primary
                                          : const Color(0xFF8386F4))
                                      .withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  isWav
                                      ? Icons.audiotrack_rounded
                                      : Icons.piano_rounded,
                                  color: isWav
                                      ? AppColors.primary
                                      : const Color(0xFF8386F4),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rec.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${isWav ? "WAV" : "MIDI"} · $kb KB',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  SharePlus.instance.share(
                                    ShareParams(files: [XFile(rec.file.path)]),
                                  );
                                },
                                icon: const Icon(
                                  Icons.share_rounded,
                                  color: AppColors.ink,
                                ),
                              ),
                              IconButton(
                                onPressed: () async {
                                  await widget.repository.deleteExport(rec.file);
                                  await _load();
                                },
                                icon: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: AppColors.danger,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _chip(String label, int idx) {
    final active = _filter == idx;
    return GestureDetector(
      onTap: () => setState(() => _filter = idx),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? AppColors.primary : AppColors.stroke,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    );
  }
}

class DraftsTab extends StatefulWidget {
  const DraftsTab({
    super.key,
    required this.repository,
    required this.refreshTick,
    required this.onOpenDraft,
  });

  final ProjectRepository repository;
  final int refreshTick;
  final ValueChanged<Project> onOpenDraft;

  @override
  State<DraftsTab> createState() => _DraftsTabState();
}

class _DraftsTabState extends State<DraftsTab> {
  List<Project> _drafts = const [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant DraftsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.refreshTick != widget.refreshTick) {
      _load();
    }
  }

  Future<void> _load() async {
    final items = await widget.repository.loadDrafts();
    if (!mounted) return;
    setState(() {
      _drafts = items;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }
    if (_drafts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.brush_outlined,
                size: 56,
                color: AppColors.secondary,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.noDraftsTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.noDraftsBody,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.muted),
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 110),
      itemCount: _drafts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.84,
      ),
      itemBuilder: (context, idx) {
        final p = _drafts[idx];
        return GestureDetector(
          onTap: () => widget.onOpenDraft(p),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.stroke),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CustomPaint(
                        painter: MelodyCanvasPainter(
                          steps: p.steps,
                          rows: p.rows,
                          strokes: p.strokes,
                          showFilledCells: p.showFilledCells,
                          background: p.background,
                          showGrid: false,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 4, 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.title.isEmpty ? l10n.untitledMelody : p.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.ink,
                              ),
                            ),
                            Text(
                              '${p.showFilledCells ? l10n.modePixel : l10n.modeLine} · ${keyNameForMidi(p.rootMidi)} ${p.scale.localizedLabel(l10n)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        iconSize: 18,
                        onPressed: () async {
                          await widget.repository.deleteDraft(p.id);
                          await _load();
                        },
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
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
