import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../domain/models/brush.dart';
import '../../domain/models/drawing_background.dart';
import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';

class CubeLattice {
  CubeLattice(this.steps, this.rows, double width, double height) {
    latticeRows =
        math.max(((steps * height) / math.max(width, 1.0)).round(), 1);
    rowHeight = height / latticeRows;
  }

  final int steps;
  final int rows;
  late final int latticeRows;
  late final double rowHeight;

  int latticeRowFor(int row) =>
      (((row + 0.5) * latticeRows) / rows).floor().clamp(0, latticeRows - 1);

  int latticeRowAt(double y) =>
      (y / rowHeight).floor().clamp(0, latticeRows - 1);
}

class GridGeometry {
  GridGeometry(this.steps, this.rows, this.width, this.height)
      : cellWidth = steps > 0 ? width / steps : 0.0,
        cellHeight = rows > 0 ? height / rows : 0.0,
        lattice = CubeLattice(steps, rows, width, height);

  final int steps;
  final int rows;
  final double width;
  final double height;
  final double cellWidth;
  final double cellHeight;
  final CubeLattice lattice;

  bool get isEmpty => cellWidth <= 0 || cellHeight <= 0;

  int columnAt(double x) => (x / cellWidth).floor().clamp(0, steps - 1);
  int rowAt(double y) => (y / cellHeight).floor().clamp(0, rows - 1);
  int cellIndex(int col, int row) => row * steps + col;
}

class StrokeRasterizer {
  StrokeRasterizer({
    required this.instrument,
    required this.tool,
    required this.geometry,
    required this.cubeMode,
    this.brush = BrushType.pen,
    this.widthPx,
  });

  final Instrument instrument;
  final Tool tool;
  final GridGeometry geometry;
  final bool cubeMode;
  final BrushType brush;
  final double? widthPx;

  final List<NormPoint> _points = [];
  final Set<int> _cells = <int>{};
  int _lastCol = -1;
  int _lastRow = -1;

  bool get hasCells => _cells.isNotEmpty;
  bool get _eraserOnLattice => cubeMode && tool == Tool.eraser;

  void addSample(double rawX, double rawY) {
    if (geometry.isEmpty) return;
    final x = rawX.clamp(0.0, math.max(0.0, geometry.width - 1.0)).toDouble();
    final y = rawY.clamp(0.0, math.max(0.0, geometry.height - 1.0)).toDouble();
    _points.add(NormPoint(x / geometry.width, y / geometry.height));

    final col = geometry.columnAt(x);
    final row = _eraserOnLattice
        ? geometry.lattice.latticeRowAt(y)
        : geometry.rowAt(y);

    if (_lastCol == -1 || (_lastCol == col && _lastRow == row)) {
      _visit(col, row);
    } else {
      for (final pt in _bresenham(_lastCol, _lastRow, col, row)) {
        _visit(pt.$1, pt.$2);
      }
    }
    _lastCol = col;
    _lastRow = row;
  }

  Stroke toStroke() => Stroke(
        instrument: instrument,
        points: List.unmodifiable(_points),
        cells: List.unmodifiable(_cells),
        tool: tool,
        widthPx: widthPx,
        brush: brush,
      );

  void _visit(int col, int row) {
    if (!_eraserOnLattice) {
      _cells.add(geometry.cellIndex(col, row));
      return;
    }
    for (int r = 0; r < geometry.rows; r++) {
      if (geometry.lattice.latticeRowFor(r) == row) {
        _cells.add(geometry.cellIndex(col, r));
      }
    }
  }

  static List<(int, int)> _bresenham(int x0, int y0, int x1, int y1) {
    final out = <(int, int)>[];
    final dx = (x1 - x0).abs();
    final dy = (y1 - y0).abs();
    final sx = x0 < x1 ? 1 : -1;
    final sy = y0 < y1 ? 1 : -1;
    int err = dx - dy;
    int cx = x0;
    int cy = y0;
    while (true) {
      out.add((cx, cy));
      if (cx == x1 && cy == y1) return out;
      final e2 = err * 2;
      if (e2 > -dy) {
        err -= dy;
        cx += sx;
      }
      if (e2 < dx) {
        err += dx;
        cy += sy;
      }
    }
  }
}

class SprayPattern {
  const SprayPattern._();

  static const int _dotsPerStep = 3;
  static const double _minStepPx = 2.0;
  static const double _stepOfWidth = 0.25;
  static const double _twoPi = 2.0 * math.pi;

  static double _unit(int seed, int frame, int n, int axis) {
    int h = ((seed * 73856093) ^
            (frame * 19349663) ^
            (n * 83492791) ^
            (axis * 0x9E3779B1)) &
        0xFFFFFFFF;
    h = ((h ^ (h >>> 13)) * 1540483477) & 0xFFFFFFFF;
    return ((h ^ (h >>> 15)) & 0xFFFF) / 65536.0;
  }

  static List<Offset> dots(
    List<NormPoint> points,
    double width,
    double height,
    double widthPx,
    int seed,
    int frame,
  ) {
    if (points.isEmpty) return const [];
    final out = <Offset>[];
    final radius = widthPx / 2.0;
    final step = math.max(_minStepPx, widthPx * _stepOfWidth);
    int sampleIndex = 0;

    void emit(double cx, double cy) {
      for (int k = 0; k < _dotsPerStep; k++) {
        final idx = sampleIndex * _dotsPerStep + k;
        final r = math.sqrt(_unit(seed, frame, idx, 0)) * radius;
        final angle = _unit(seed, frame, idx, 1) * _twoPi;
        out.add(Offset(cx + math.cos(angle) * r, cy + math.sin(angle) * r));
      }
      sampleIndex++;
    }

    double prevX = points.first.x.clamp(0.0, 1.0) * width;
    double prevY = points.first.y.clamp(0.0, 1.0) * height;
    emit(prevX, prevY);

    double carry = 0.0;
    for (int i = 1; i < points.length; i++) {
      final nx = points[i].x.clamp(0.0, 1.0) * width;
      final ny = points[i].y.clamp(0.0, 1.0) * height;
      final dx = nx - prevX;
      final dy = ny - prevY;
      final dist = math.sqrt(dx * dx + dy * dy);
      double d = step - carry;
      while (d <= dist && dist > 0) {
        final t = d / dist;
        emit(prevX + dx * t, prevY + dy * t);
        d += step;
      }
      carry = dist - (d - step);
      prevX = nx;
      prevY = ny;
    }
    return out;
  }
}

class StrokeWiggle {
  const StrokeWiggle._();

  static const int frames = 3;
  static const int off = -1;
  static const int _knotEvery = 4;
  static const double _spacingPx = 6.0;

  static double _hash(int seed, int frame, int knot, int axis) {
    int h = ((seed * 73856093) ^
            (frame * 19349663) ^
            (knot * 83492791) ^
            (axis * 0x9E3779B1)) &
        0xFFFFFFFF;
    h = ((h ^ (h >>> 13)) * 1540483477) & 0xFFFFFFFF;
    return (((h ^ (h >>> 15)) & 0xFFFF) / 32767.5) - 1.0;
  }

  static double _noise(int seed, int frame, int index, int axis) {
    final k = index ~/ _knotEvery;
    final f = (index % _knotEvery) / _knotEvery;
    final smooth = f * f * (3.0 - 2.0 * f);
    final a = _hash(seed, frame, k, axis);
    final b = _hash(seed, frame, k + 1, axis);
    return a + (b - a) * smooth;
  }

  static double dotOffset(int seed, int frame, int axis, double amplitude) =>
      _noise(seed, frame, 0, axis) * amplitude;

  static Path buildPath(
    List<NormPoint> points,
    double width,
    double height,
    int seed,
    int frame,
    double amplitude,
  ) {
    final path = Path();
    if (points.isEmpty) return path;

    double px = points.first.x.clamp(0.0, 1.0) * width;
    double py = points.first.y.clamp(0.0, 1.0) * height;
    path.moveTo(
      px + _noise(seed, frame, 0, 0) * amplitude,
      py + _noise(seed, frame, 0, 1) * amplitude,
    );

    double carry = 0.0;
    int idx = 1;
    for (int i = 1; i < points.length; i++) {
      final nx = points[i].x.clamp(0.0, 1.0) * width;
      final ny = points[i].y.clamp(0.0, 1.0) * height;
      final dx = nx - px;
      final dy = ny - py;
      final dist = math.sqrt(dx * dx + dy * dy);
      double d = _spacingPx - carry;
      while (d <= dist && dist > 0) {
        final t = d / dist;
        final wx = px + dx * t + _noise(seed, frame, idx, 0) * amplitude;
        final wy = py + dy * t + _noise(seed, frame, idx, 1) * amplitude;
        path.lineTo(wx, wy);
        idx++;
        d += _spacingPx;
      }
      carry = dist - (d - _spacingPx);
      px = nx;
      py = ny;
    }
    if (carry > 0) {
      path.lineTo(
        px + _noise(seed, frame, idx, 0) * amplitude,
        py + _noise(seed, frame, idx, 1) * amplitude,
      );
    }
    return path;
  }
}

class MelodyCanvasPainter extends CustomPainter {
  MelodyCanvasPainter({
    required this.steps,
    required this.rows,
    required this.strokes,
    required this.showFilledCells,
    this.background,
    this.backgroundImage,
    this.playhead = -1.0,
    this.wiggleFrame = -1,
    this.showGrid = true,
  });

  final int steps;
  final int rows;
  final List<Stroke> strokes;
  final bool showFilledCells;
  final DrawingBackground? background;
  final ui.Image? backgroundImage;
  final double playhead;
  final int wiggleFrame;
  final bool showGrid;

  static const _paintbrushPasses = [
    (1.0, 70),
    (0.8, 110),
    (0.55, 190),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    _drawBackground(canvas, size);
    if (showGrid) {
      _drawGrid(canvas, size);
    }

    final geometry = GridGeometry(steps, rows, size.width, size.height);
    if (showFilledCells) {
      _drawCubes(canvas, geometry);
    } else {
      _drawStrokes(canvas, geometry);
    }

    if (playhead >= 0.0) {
      final px = playhead * size.width;
      final linePaint = Paint()
        ..color = const Color(0xFF222222)
        ..strokeWidth = 1.25;
      canvas.drawLine(Offset(px, 0), Offset(px, size.height), linePaint);
      if (!showFilledCells) {
        _drawPlayheadDots(canvas, size, px);
      }
    }
  }

  void _drawBackground(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = Colors.white);
    final bg = background;
    if (bg == null) return;

    switch (bg) {
      case SolidColorBackground():
        final c = bg.color.withValues(alpha: bg.opacity);
        canvas.drawRect(rect, Paint()..color = c);
      case GradientBackground():
        final shader = bg.radial
            ? RadialGradient(
                colors: [bg.startColor, bg.endColor],
              ).createShader(rect)
            : LinearGradient(
                colors: [bg.startColor, bg.endColor],
              ).createShader(rect);
        final paint = Paint()
          ..shader = shader
          ..color = Colors.white.withValues(alpha: bg.opacity);
        canvas.drawRect(rect, paint);
      case AssetPhotoBackground():
      case LocalPhotoBackground():
        final img = backgroundImage;
        if (img != null) {
          final srcW = img.width.toDouble();
          final srcH = img.height.toDouble();
          final scale = math.max(size.width / srcW, size.height / srcH);
          final drawW = srcW * scale;
          final drawH = srcH * scale;
          final dst = Rect.fromLTWH(
            (size.width - drawW) / 2,
            (size.height - drawH) / 2,
            drawW,
            drawH,
          );
          canvas.save();
          canvas.clipRect(rect);
          canvas.drawImageRect(
            img,
            Rect.fromLTWH(0, 0, srcW, srcH),
            dst,
            Paint()
              ..filterQuality = FilterQuality.medium
              ..color = Colors.white.withValues(alpha: bg.opacity),
          );
          canvas.restore();
        }
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0x0D000000)
      ..strokeWidth = 1.0;
    const step = 20.0;
    for (double x = 18.0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 5.0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  void _drawCubes(Canvas canvas, GridGeometry geometry) {
    final grid = List<Instrument?>.filled(steps * rows, null);
    for (final s in strokes) {
      final inst = s.tool == Tool.eraser ? null : s.instrument;
      for (final c in s.cells) {
        if (c >= 0 && c < grid.length) {
          grid[c] = inst;
        }
      }
    }

    final lattice = geometry.lattice;
    final drawn = List<bool>.filled(steps * lattice.latticeRows, false);
    final cw = geometry.cellWidth;
    final rh = lattice.rowHeight;
    final inset = math.min(1.0, math.min(cw * 0.1, rh * 0.1));
    final radius = Radius.circular(math.min(cw, rh) * 0.12);

    for (int r = rows - 1; r >= 0; r--) {
      for (int c = 0; c < steps; c++) {
        final inst = grid[r * steps + c];
        if (inst == null) continue;
        final lr = lattice.latticeRowFor(r);
        final key = lr * steps + c;
        if (drawn[key]) continue;
        drawn[key] = true;

        final alpha = _cubeAlpha(
          playhead,
          geometry.width,
          (c + 0.5) * cw,
          cw,
        );
        final rect = Rect.fromLTRB(
          c * cw + inset,
          lr * rh + inset,
          (c + 1) * cw - inset,
          (lr + 1) * rh - inset,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, radius),
          Paint()..color = inst.color.withAlpha(alpha),
        );
      }
    }
  }

  int _cubeAlpha(
    double progress,
    double width,
    double cellCenterX,
    double cellWidth,
  ) {
    if (progress >= 0.0 && cellWidth > 0.0) {
      final d = ((progress * width) - cellCenterX) / cellWidth;
      if (d > 0.0 && d < 3.0) {
        final fadeIn = (d / 0.4).clamp(0.0, 1.0);
        final fadeOut = ((3.0 - d) / 2.5).clamp(0.0, 1.0);
        return ((1.0 - math.min(fadeIn, fadeOut) * 0.7) * 255.0).toInt();
      }
    }
    return 255;
  }

  void _drawStrokes(Canvas canvas, GridGeometry geometry) {
    final bounds = Rect.fromLTWH(0, 0, geometry.width, geometry.height);
    canvas.saveLayer(bounds, Paint());

    final eraserPaint = Paint()..blendMode = BlendMode.clear;
    for (final stroke in strokes) {
      if (stroke.tool == Tool.eraser) {
        for (final cell in stroke.cells) {
          final col = cell % steps;
          final row = cell ~/ steps;
          canvas.drawRect(
            Rect.fromLTWH(
              col * geometry.cellWidth,
              row * geometry.cellHeight,
              geometry.cellWidth,
              geometry.cellHeight,
            ),
            eraserPaint,
          );
        }
      } else if (stroke.points.isNotEmpty) {
        _drawBrushStroke(canvas, geometry, stroke);
      }
    }
    canvas.restore();
  }

  void _drawBrushStroke(Canvas canvas, GridGeometry geometry, Stroke stroke) {
    final widthPx = stroke.widthPx ?? 6.0;
    final pts = stroke.points;
    final doWiggle = wiggleFrame != StrokeWiggle.off;
    final seed = pts.first.hashCode;

    final paint = Paint()
      ..color = stroke.instrument.color.withAlpha(200)
      ..style = PaintingStyle.stroke
      ..strokeWidth = widthPx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    if (stroke.brush == BrushType.spray) {
      final dots = SprayPattern.dots(
        pts,
        geometry.width,
        geometry.height,
        widthPx,
        seed,
        doWiggle ? wiggleFrame : 0,
      );
      paint.strokeWidth = 1.6;
      canvas.drawPoints(ui.PointMode.points, dots, paint);
      return;
    }

    if (pts.length == 1 || (pts.length == 2 && pts[0] == pts[1])) {
      final ox = doWiggle ? StrokeWiggle.dotOffset(seed, wiggleFrame, 0, 1.2) : 0.0;
      final oy = doWiggle ? StrokeWiggle.dotOffset(seed, wiggleFrame, 1, 1.2) : 0.0;
      canvas.drawCircle(
        Offset(pts.first.x * geometry.width + ox, pts.first.y * geometry.height + oy),
        widthPx / 2.0,
        Paint()..color = stroke.instrument.color.withAlpha(200),
      );
      return;
    }

    final Path path;
    if (doWiggle) {
      path = StrokeWiggle.buildPath(
        pts,
        geometry.width,
        geometry.height,
        seed,
        wiggleFrame,
        1.2,
      );
    } else {
      path = Path();
      for (int i = 0; i < pts.length; i++) {
        final x = pts[i].x.clamp(0.0, 1.0) * geometry.width;
        final y = pts[i].y.clamp(0.0, 1.0) * geometry.height;
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
    }

    switch (stroke.brush) {
      case BrushType.pen:
      case BrushType.spray:
        canvas.drawPath(path, paint);
      case BrushType.pencil:
        paint.color = stroke.instrument.color.withAlpha(170);
        canvas.drawPath(path, paint);
      case BrushType.marker:
        paint.color = stroke.instrument.color.withAlpha(235);
        canvas.drawPath(path, paint);
      case BrushType.dotted:
        paint.color = stroke.instrument.color.withAlpha(255);
        final gap = widthPx * 2.2;
        for (final metric in path.computeMetrics()) {
          for (double d = 0; d <= metric.length; d += gap) {
            final tangent = metric.getTangentForOffset(d);
            if (tangent != null) {
              canvas.drawCircle(
                tangent.position,
                widthPx / 2.0,
                Paint()..color = stroke.instrument.color,
              );
            }
          }
        }
      case BrushType.paintbrush:
        for (final (scale, alpha) in _paintbrushPasses) {
          paint
            ..strokeWidth = widthPx * scale
            ..color = stroke.instrument.color.withAlpha(alpha);
          canvas.drawPath(path, paint);
        }
    }
  }

  void _drawPlayheadDots(Canvas canvas, Size size, double px) {
    const radius = 4.0;
    final dotPaint = Paint()..color = const Color(0xFF263A35);
    for (int sIdx = 0; sIdx < strokes.length; sIdx++) {
      final s = strokes[sIdx];
      if (s.tool != Tool.brush || s.points.isEmpty) continue;
      final pts = s.points;
      double? lastY;
      void emitY(double normY) {
        if (_erasedLater(sIdx, playhead, normY)) return;
        final py = normY * size.height;
        if (lastY == null || (py - lastY!).abs() >= radius) {
          canvas.drawCircle(Offset(px, py), radius, dotPaint);
          lastY = py;
        }
      }

      if (pts.length == 1) {
        if ((pts.first.x - playhead).abs() * size.width <= radius) {
          emitY(pts.first.y);
        }
        continue;
      }
      for (int i = 1; i < pts.length; i++) {
        final a = pts[i - 1];
        final b = pts[i];
        final dx = b.x - a.x;
        if (dx.abs() < 1e-6) {
          if ((playhead - a.x).abs() * size.width <= radius) {
            emitY((a.y + b.y) * 0.5);
          }
        } else if (playhead >= math.min(a.x, b.x) &&
            playhead <= math.max(a.x, b.x)) {
          final t = (playhead - a.x) / dx;
          emitY(a.y + (b.y - a.y) * t);
        }
      }
    }
  }

  bool _erasedLater(int strokeIdx, double nx, double ny) {
    final cell = GridMath.cellAt(NormPoint(nx, ny), steps, rows);
    for (int i = strokeIdx + 1; i < strokes.length; i++) {
      final s = strokes[i];
      if (s.tool == Tool.eraser && s.cells.contains(cell)) return true;
    }
    return false;
  }

  @override
  bool shouldRepaint(covariant MelodyCanvasPainter oldDelegate) =>
      oldDelegate.strokes != strokes ||
      oldDelegate.showFilledCells != showFilledCells ||
      oldDelegate.background != background ||
      oldDelegate.backgroundImage != backgroundImage ||
      oldDelegate.playhead != playhead ||
      oldDelegate.wiggleFrame != wiggleFrame ||
      oldDelegate.showGrid != showGrid;
}
