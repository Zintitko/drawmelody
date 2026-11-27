import 'dart:math' as math;

import 'beats.dart';
import 'brush.dart';
import 'drawing_background.dart';
import 'instrument.dart';
import 'scale.dart';

class NormPoint {
  const NormPoint(this.x, this.y);

  final double x;
  final double y;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NormPoint && x == other.x && y == other.y;

  @override
  int get hashCode => Object.hash(x, y);
}

class Cell {
  const Cell({
    required this.col,
    required this.row,
    required this.instrument,
  });

  final int col;
  final int row;
  final Instrument instrument;
}

class Note {
  const Note({
    required this.step,
    required this.length,
    required this.row,
    required this.instrument,
  });

  final int step;
  final int length;
  final int row;
  final Instrument instrument;
}

class Stroke {
  const Stroke({
    required this.instrument,
    required this.points,
    required this.cells,
    this.tool = Tool.brush,
    this.widthPx,
    this.brush = BrushType.pen,
  });

  final Instrument instrument;
  final List<NormPoint> points;
  final List<int> cells;
  final Tool tool;
  final double? widthPx;
  final BrushType brush;
}

class GridMath {
  const GridMath._();

  static int cellAt(NormPoint point, int steps, int rows) {
    final row = (point.y * rows).floor().clamp(0, rows - 1);
    final col = (point.x * steps).floor().clamp(0, steps - 1);
    return row * steps + col;
  }

  static List<int> cellsAlong(List<NormPoint> points, int steps, int rows) {
    if (points.isEmpty) return const [];
    final out = <int>{};
    out.add(cellAt(points.first, steps, rows));
    for (int idx = 1; idx < points.length; idx++) {
      final a = points[idx - 1];
      final b = points[idx];
      final dx = (b.x - a.x).abs() * steps;
      final dy = (b.y - a.y).abs() * rows;
      final segs = math.max(1, (math.max(dx, dy) * 2.0).ceil());
      for (int i = 1; i <= segs; i++) {
        final t = i / segs;
        out.add(
          cellAt(
            NormPoint(a.x + (b.x - a.x) * t, a.y + (b.y - a.y) * t),
            steps,
            rows,
          ),
        );
      }
    }
    return out.toList();
  }
}

class Project {
  const Project({
    this.id = '',
    this.title = '',
    this.createdAt = 0,
    this.updatedAt = 0,
    this.steps = defaultSteps,
    this.rows = defaultRows,
    this.bpm = defaultBpm,
    this.rootMidi = defaultRootMidi,
    this.scale = MusicalScale.pentatonic,
    this.beats = const Beats(),
    this.showFilledCells = false,
    this.selectedInstrument = Instrument.softKey,
    this.selectedTool = Tool.brush,
    this.selectedBrush = BrushType.pen,
    this.selectedBrushSize = BrushSize.medium,
    this.background,
    this.strokes = const [],
  });

  static const double defaultBpm = 120.0;
  static const double minBpm = 60.0;
  static const double maxBpm = 200.0;
  static const int defaultRootMidi = 48;
  static const int minRootMidi = 48;
  static const int maxRootMidi = 59;
  static const int defaultRows = 32;
  static const int defaultSteps = 24;

  final String id;
  final String title;
  final int createdAt;
  final int updatedAt;
  final int steps;
  final int rows;
  final double bpm;
  final int rootMidi;
  final MusicalScale scale;
  final Beats beats;
  final bool showFilledCells;
  final Instrument selectedInstrument;
  final Tool selectedTool;
  final BrushType selectedBrush;
  final BrushSize selectedBrushSize;
  final DrawingBackground? background;
  final List<Stroke> strokes;

  List<List<Instrument?>> _buildGrid() {
    final grid = List.generate(
      rows,
      (_) => List<Instrument?>.filled(steps, null),
    );
    for (final stroke in strokes) {
      final inst = stroke.tool == Tool.eraser ? null : stroke.instrument;
      for (final cell in stroke.cells) {
        if (cell >= 0 && cell < rows * steps) {
          grid[cell ~/ steps][cell % steps] = inst;
        }
      }
    }
    return grid;
  }

  List<Cell> cells() {
    final grid = _buildGrid();
    final result = <Cell>[];
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < steps; c++) {
        final inst = grid[r][c];
        if (inst != null) {
          result.add(Cell(col: c, row: r, instrument: inst));
        }
      }
    }
    return result;
  }

  List<Note> notes() {
    final grid = _buildGrid();
    final result = <Note>[];
    for (int r = 0; r < rows; r++) {
      int c = 0;
      while (c < steps) {
        final inst = grid[r][c];
        if (inst == null) {
          c++;
        } else {
          int len = 1;
          while (c + len < steps && grid[r][c + len] == inst) {
            len++;
          }
          result.add(Note(step: c, length: len, row: r, instrument: inst));
          c += len;
        }
      }
    }
    return result;
  }

  bool get isEmpty => cells().isEmpty;

  Project withBpm(double value) =>
      copyWith(bpm: value.clamp(minBpm, maxBpm));

  Project copyWith({
    String? id,
    String? title,
    int? createdAt,
    int? updatedAt,
    int? steps,
    int? rows,
    double? bpm,
    int? rootMidi,
    MusicalScale? scale,
    Beats? beats,
    bool? showFilledCells,
    Instrument? selectedInstrument,
    Tool? selectedTool,
    BrushType? selectedBrush,
    BrushSize? selectedBrushSize,
    DrawingBackground? background,
    bool clearBackground = false,
    List<Stroke>? strokes,
  }) {
    return Project(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      steps: steps ?? this.steps,
      rows: rows ?? this.rows,
      bpm: bpm ?? this.bpm,
      rootMidi: rootMidi ?? this.rootMidi,
      scale: scale ?? this.scale,
      beats: beats ?? this.beats,
      showFilledCells: showFilledCells ?? this.showFilledCells,
      selectedInstrument: selectedInstrument ?? this.selectedInstrument,
      selectedTool: selectedTool ?? this.selectedTool,
      selectedBrush: selectedBrush ?? this.selectedBrush,
      selectedBrushSize: selectedBrushSize ?? this.selectedBrushSize,
      background: clearBackground ? null : (background ?? this.background),
      strokes: strokes ?? this.strokes,
    );
  }
}
