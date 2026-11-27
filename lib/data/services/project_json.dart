import 'dart:convert';

import '../../domain/models/beats.dart';
import '../../domain/models/brush.dart';
import '../../domain/models/drawing_background.dart';
import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';
import '../../domain/models/scale.dart';

class ProjectJson {
  const ProjectJson._();

  static const int version = 1;

  static Project parse(String jsonString, {String fallbackId = ''}) {
    final map = jsonDecode(jsonString) as Map<String, dynamic>;
    final steps = (map['steps'] as num?)?.toInt() ?? Project.defaultSteps;
    final rows = (map['rows'] as num?)?.toInt() ?? Project.defaultRows;

    final rawStrokes = (map['strokes'] as List<dynamic>?) ?? const [];
    final strokes = rawStrokes.map((item) {
      final s = item as Map<String, dynamic>;
      final rawPoints = (s['points'] as List<dynamic>?) ?? const [];
      final points = rawPoints.map((pt) {
        final pair = pt as List<dynamic>;
        return NormPoint(
          (pair[0] as num).toDouble(),
          (pair[1] as num).toDouble(),
        );
      }).toList();

      final rawCells = s['cells'] as List<dynamic>?;
      final List<int> cells;
      if (rawCells != null) {
        cells = rawCells
            .map((c) => (c as num).toInt())
            .where((c) => c >= 0 && c < steps * rows)
            .toList();
      } else {
        cells = GridMath.cellsAlong(points, steps, rows);
      }

      return Stroke(
        instrument: Instrument.parse(s['instrument'] as String?),
        points: points,
        cells: cells,
        tool: Tool.parse(s['tool'] as String?),
        widthPx: (s['widthPx'] as num?)?.toDouble(),
        brush: BrushType.parse(s['brush'] as String?),
      );
    }).toList();

    final idRaw = (map['id'] as String?) ?? '';
    return Project(
      id: idRaw.isEmpty ? fallbackId : idRaw,
      title: (map['title'] as String?) ?? '',
      createdAt: (map['createdAt'] as num?)?.toInt() ?? 0,
      updatedAt: (map['updatedAt'] as num?)?.toInt() ?? 0,
      steps: steps,
      rows: rows,
      bpm: (map['bpm'] as num?)?.toDouble() ?? Project.defaultBpm,
      rootMidi: (map['rootMidi'] as num?)?.toInt() ?? Project.defaultRootMidi,
      scale: MusicalScale.parse(map['scale'] as String?),
      beats: _parseBeats(map['beats'] as Map<String, dynamic>?),
      showFilledCells: (map['showFilledCells'] as bool?) ?? false,
      selectedInstrument:
          Instrument.parse(map['selectedInstrument'] as String?),
      selectedTool: Tool.parse(map['selectedTool'] as String?),
      selectedBrush: BrushType.parse(map['selectedBrush'] as String?),
      selectedBrushSize: BrushSize.parse(map['selectedBrushSize'] as String?),
      background:
          _parseBackground(map['drawingBackground'] as Map<String, dynamic>?),
      strokes: strokes,
    );
  }

  static String toJson(Project project) {
    final map = <String, dynamic>{
      'version': version,
      'id': project.id,
      'title': project.title,
      'createdAt': project.createdAt,
      'updatedAt': project.updatedAt,
      'steps': project.steps,
      'rows': project.rows,
      'bpm': project.bpm,
      'rootMidi': project.rootMidi,
      'scale': project.scale.jsonName,
      'beats': _beatsToMap(project.beats),
      'showFilledCells': project.showFilledCells,
      'selectedInstrument': project.selectedInstrument.jsonName,
      'selectedTool': project.selectedTool.jsonName,
      'selectedBrush': project.selectedBrush.jsonName,
      'selectedBrushSize': project.selectedBrushSize.jsonName,
      'drawingBackground':
          project.background == null ? null : _bgToMap(project.background!),
      'strokes': project.strokes.map((s) {
        return <String, dynamic>{
          'instrument': s.instrument.jsonName,
          'tool': s.tool.jsonName,
          'brush': s.brush.jsonName,
          if (s.widthPx != null) 'widthPx': s.widthPx,
          'points': s.points.map((p) => [p.x, p.y]).toList(),
          'cells': s.cells,
        };
      }).toList(),
    };
    return jsonEncode(map);
  }

  static Beats _parseBeats(Map<String, dynamic>? map) {
    if (map == null) return const Beats();
    final drum = (map['drum'] as bool?) ?? false;
    return Beats(
      bass: (map['bass'] as bool?) ?? false,
      arpeggio: (map['arpeggio'] as bool?) ?? false,
      kick: (map['kick'] as bool?) ?? drum,
      snare: (map['snare'] as bool?) ?? drum,
      clap: (map['clap'] as bool?) ?? false,
      hiHat: (map['hiHat'] as bool?) ?? drum,
      hiHatEighths: (map['hiHatEighths'] as bool?) ?? false,
      openHat: (map['openHat'] as bool?) ?? false,
      tom: (map['tom'] as bool?) ?? false,
    );
  }

  static Map<String, dynamic> _beatsToMap(Beats b) => {
        'bass': b.bass,
        'drum': b.drum,
        'arpeggio': b.arpeggio,
        'kick': b.kick,
        'snare': b.snare,
        'clap': b.clap,
        'hiHat': b.hiHat,
        'hiHatEighths': b.hiHatEighths,
        'openHat': b.openHat,
        'tom': b.tom,
      };

  static DrawingBackground? _parseBackground(Map<String, dynamic>? map) {
    if (map == null) return null;
    final opacity =
        ((map['opacity'] as num?)?.toDouble() ?? 1.0).clamp(0.0, 1.0);
    final type = map['type'] as String?;
    switch (type) {
      case 'color':
        return SolidColorBackground(
          colorValue: (map['color'] as num).toInt(),
          custom: (map['custom'] as bool?) ?? false,
          opacity: opacity,
        );
      case 'gradient':
      case 'radial':
        return GradientBackground(
          startColorValue: (map['startColor'] as num).toInt(),
          endColorValue: (map['endColor'] as num).toInt(),
          radial: type == 'radial',
          opacity: opacity,
        );
      case 'asset_photo':
        return AssetPhotoBackground(
          path: map['path'] as String,
          opacity: opacity,
        );
      case 'local_photo':
        return LocalPhotoBackground(
          path: map['path'] as String,
          opacity: opacity,
        );
      default:
        return null;
    }
  }

  static Map<String, dynamic> _bgToMap(DrawingBackground bg) {
    return switch (bg) {
      SolidColorBackground() => {
          'type': 'color',
          'color': bg.colorValue,
          'custom': bg.custom,
          'opacity': bg.opacity,
        },
      GradientBackground() => {
          'type': bg.radial ? 'radial' : 'gradient',
          'startColor': bg.startColorValue,
          'endColor': bg.endColorValue,
          'opacity': bg.opacity,
        },
      AssetPhotoBackground() => {
          'type': 'asset_photo',
          'path': bg.path,
          'opacity': bg.opacity,
        },
      LocalPhotoBackground() => {
          'type': 'local_photo',
          'path': bg.path,
          'opacity': bg.opacity,
        },
    };
  }
}
