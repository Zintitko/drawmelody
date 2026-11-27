import 'package:flutter/material.dart';

import '../../../data/ads/reward_unlock_service.dart';
import '../../../data/services/built_in_templates.dart';
import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../../core/canvas_renderer.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({
    super.key,
    required this.unlockService,
    required this.onStartLine,
    required this.onStartPixel,
    required this.onOpenTemplate,
  });

  final RewardUnlockService unlockService;
  final VoidCallback onStartLine;
  final VoidCallback onStartPixel;
  final ValueChanged<MelodyTemplate> onOpenTemplate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final trending = BuiltInTemplates.trending;
    final all = BuiltInTemplates.all;

    return ListenableBuilder(
      listenable: unlockService,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 110),
        children: [
          // Mint Hero Card
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CustomPaint(
              painter: _HomeHeroPainter(),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.startCreating,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.appTagline,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _heroButton(
                            icon: Icons.gesture_rounded,
                            label: l10n.modeLine,
                            onTap: onStartLine,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _heroButton(
                            icon: Icons.grid_view_rounded,
                            label: l10n.modePixel,
                            onTap: onStartPixel,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Trend section
          const SizedBox(height: 20),
          Row(
            children: [
              Text(
                l10n.sectionTrend,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.local_fire_department_rounded,
                color: Color(0xFFF26A2E),
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 185,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: trending.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, idx) {
                final tpl = trending[idx];
                final locked = unlockService.isTemplateLocked(tpl.id);
                final watched = unlockService.watchCount(
                  RewardUnlockService.templateFeatureKey(tpl.id),
                );
                return SizedBox(
                  width: 152,
                  child: _TemplateCard(
                    template: tpl,
                    locked: locked,
                    watched: watched,
                    requiredWatches: unlockService.requiredWatches,
                    onTap: () => onOpenTemplate(tpl),
                  ),
                );
              },
            ),
          ),

          // Fun Ideas grid
          const SizedBox(height: 22),
          Text(
            l10n.sectionFunIdeas,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: all.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.86,
            ),
            itemBuilder: (context, idx) {
              final tpl = all[idx];
              final locked = unlockService.isTemplateLocked(tpl.id);
              final watched = unlockService.watchCount(
                RewardUnlockService.templateFeatureKey(tpl.id),
              );
              return _TemplateCard(
                template: tpl,
                locked: locked,
                watched: watched,
                requiredWatches: unlockService.requiredWatches,
                onTap: () => onOpenTemplate(tpl),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _heroButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 24),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({
    required this.template,
    required this.locked,
    required this.watched,
    required this.requiredWatches,
    required this.onTap,
  });

  final MelodyTemplate template;
  final bool locked;
  final int watched;
  final int requiredWatches;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = template.project;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.templatePaper,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.templateBorder, width: 1.5),
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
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
                    if (locked)
                      PositionedDirectional(
                        top: 6,
                        end: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.black.withValues(alpha: 0.78),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.lock_rounded,
                                size: 11,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '$watched/$requiredWatches',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          template.localizedTitle(l10n),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                          ),
                        ),
                        Text(
                          '${p.showFilledCells ? l10n.modePixel : l10n.modeLine} · ${l10n.bpmUnit(p.bpm.round())}',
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
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: AppColors.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.play_arrow_rounded,
                      size: 18,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeroPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final fill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color.fromARGB(255, 149, 242, 218),
          Color.fromARGB(255, 61, 138, 113),
        ],
      ).createShader(rect);
    canvas.drawRect(rect, fill);

    final gridPaint = Paint()
      ..color = Colors.white.withAlpha(26)
      ..strokeWidth = 0.8;
    final step = size.width / 18.0;
    for (double x = step * 0.45; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = step * 0.7; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
