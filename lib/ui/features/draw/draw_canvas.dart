import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../l10n/l10n_extensions.dart';
import '../../core/app_theme.dart';
import '../../core/canvas_renderer.dart';
import 'draw_view_model.dart';

class DrawCanvasWidget extends StatefulWidget {
  const DrawCanvasWidget({super.key, required this.viewModel});

  final DrawViewModel viewModel;

  @override
  State<DrawCanvasWidget> createState() => _DrawCanvasWidgetState();
}

class _DrawCanvasWidgetState extends State<DrawCanvasWidget>
    with SingleTickerProviderStateMixin {
  late final Ticker _playheadTicker;
  Timer? _wiggleTimer;
  int _wiggleFrame = 0;

  double _scale = 1.0;
  Offset _offset = Offset.zero;
  double _baseScale = 1.0;
  Offset _baseFocal = Offset.zero;
  Offset _baseOffset = Offset.zero;
  bool _isMultiTouch = false;

  @override
  void initState() {
    super.initState();
    _playheadTicker = createTicker((_) {
      if (widget.viewModel.isPlaying && mounted) {
        setState(() {});
      }
    })..start();

    _wiggleTimer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      if (!mounted) return;
      if (widget.viewModel.lineBoil && !widget.viewModel.project.showFilledCells) {
        setState(() {
          _wiggleFrame = (_wiggleFrame + 1) % StrokeWiggle.frames;
        });
      }
    });
  }

  @override
  void dispose() {
    _playheadTicker.dispose();
    _wiggleTimer?.cancel();
    super.dispose();
  }

  Offset _toCanvasPoint(Offset local) => (local - _offset) / _scale;

  void _clampOffset(Size size) {
    final minX = size.width * (1.0 - _scale);
    final minY = size.height * (1.0 - _scale);
    _offset = Offset(
      _offset.dx.clamp(minX, 0.0),
      _offset.dy.clamp(minY, 0.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return ListenableBuilder(
      listenable: vm,
      builder: (context, _) {
        final project = vm.project;
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.canvasStroke, width: 1.2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0A000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = Size(constraints.maxWidth, constraints.maxHeight);
                return Stack(
                  children: [
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onScaleStart: (details) {
                        if (details.pointerCount >= 2) {
                          _isMultiTouch = true;
                          vm.endStroke();
                          _baseScale = _scale;
                          _baseFocal = details.localFocalPoint;
                          _baseOffset = _offset;
                        } else {
                          _isMultiTouch = false;
                          vm.beginStroke(
                            _toCanvasPoint(details.localFocalPoint),
                            size,
                          );
                        }
                      },
                      onScaleUpdate: (details) {
                        if (details.pointerCount >= 2 || _isMultiTouch) {
                          if (!_isMultiTouch) {
                            _isMultiTouch = true;
                            vm.endStroke();
                            _baseScale = _scale;
                            _baseFocal = details.localFocalPoint;
                            _baseOffset = _offset;
                          }
                          setState(() {
                            final nextScale =
                                (_baseScale * details.scale).clamp(1.0, 4.0);
                            final canvasFocal =
                                (_baseFocal - _baseOffset) / _baseScale;
                            _scale = nextScale;
                            _offset = details.localFocalPoint -
                                canvasFocal * nextScale;
                            _clampOffset(size);
                          });
                        } else {
                          vm.updateStroke(
                            _toCanvasPoint(details.localFocalPoint),
                            size,
                          );
                        }
                      },
                      onScaleEnd: (_) {
                        if (_isMultiTouch) {
                          _isMultiTouch = false;
                          if (_scale < 1.05) {
                            setState(() {
                              _scale = 1.0;
                              _offset = Offset.zero;
                            });
                          }
                        } else {
                          vm.endStroke();
                        }
                      },
                      child: Transform(
                        transform: Matrix4.identity()
                          ..translateByDouble(_offset.dx, _offset.dy, 0, 1)
                          ..scaleByDouble(_scale, _scale, 1, 1),
                        child: CustomPaint(
                          size: size,
                          painter: MelodyCanvasPainter(
                            steps: project.steps,
                            rows: project.rows,
                            strokes: vm.visibleStrokes,
                            showFilledCells: project.showFilledCells,
                            background: project.background,
                            backgroundImage: vm.backgroundImage,
                            playhead: vm.playhead,
                            wiggleFrame: vm.lineBoil ? _wiggleFrame : StrokeWiggle.off,
                            showGrid: vm.showGrid,
                          ),
                        ),
                      ),
                    ),
                    if (_scale > 1.01)
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () => setState(() {
                            _scale = 1.0;
                            _offset = Offset.zero;
                          }),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.black.withValues(alpha: 0.72),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              context.l10n.zoomReset(_scale.toStringAsFixed(1)),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}
