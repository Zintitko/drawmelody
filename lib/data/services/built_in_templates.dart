import 'dart:math' as math;

import '../../domain/models/beats.dart';
import '../../domain/models/brush.dart';
import '../../domain/models/drawing_background.dart';
import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';
import '../../domain/models/scale.dart';

class MelodyTemplate {
  const MelodyTemplate({
    required this.id,
    required this.title,
    required this.category,
    required this.isHot,
    required this.project,
  });

  final String id;
  final String title;
  final String category;
  final bool isHot;
  final Project project;
}

class BuiltInTemplates {
  const BuiltInTemplates._();

  static Stroke _makeStroke(
    Instrument inst,
    List<NormPoint> pts, {
    BrushType brush = BrushType.pen,
    double widthPx = 8.0,
  }) {
    return Stroke(
      instrument: inst,
      points: pts,
      cells: GridMath.cellsAlong(pts, Project.defaultSteps, Project.defaultRows),
      brush: brush,
      widthPx: widthPx,
    );
  }

  static List<NormPoint> _arc(
    double cx,
    double cy,
    double rx,
    double ry,
    double startDeg,
    double endDeg, {
    int steps = 20,
  }) {
    return List.generate(steps + 1, (i) {
      final deg = startDeg + (endDeg - startDeg) * (i / steps);
      final rad = deg * math.pi / 180.0;
      return NormPoint(
        (cx + math.cos(rad) * rx).clamp(0.02, 0.98),
        (cy + math.sin(rad) * ry).clamp(0.02, 0.98),
      );
    });
  }

  static List<NormPoint> _wave(
    double x0,
    double x1,
    double yCenter,
    double amp,
    double cycles, {
    int steps = 28,
  }) {
    return List.generate(steps + 1, (i) {
      final t = i / steps;
      final x = x0 + (x1 - x0) * t;
      final y = yCenter + math.sin(t * cycles * 2.0 * math.pi) * amp;
      return NormPoint(x.clamp(0.02, 0.98), y.clamp(0.05, 0.95));
    });
  }

  static List<MelodyTemplate> get all => _templates;

  static List<MelodyTemplate> get trending =>
      _templates.where((t) => t.isHot).toList();

  static final List<MelodyTemplate> _templates = [
    MelodyTemplate(
      id: 'tpl_meow_cat',
      title: 'Meow Cat',
      category: 'Cat',
      isHot: true,
      project: Project(
        id: 'tpl_meow_cat',
        title: 'Meow Cat',
        bpm: 124,
        rootMidi: 52,
        scale: MusicalScale.pentatonic,
        beats: const Beats(kick: true, clap: true, hiHat: true, bass: true),
        showFilledCells: false,
        selectedInstrument: Instrument.meow,
        background: const SolidColorBackground(colorValue: 0xFFFFF6EC),
        strokes: [
          // Cute cat face outline + pointy ears
          _makeStroke(
            Instrument.meow,
            [
              // Left ear
              const NormPoint(0.24, 0.42),
              const NormPoint(0.22, 0.16),
              const NormPoint(0.38, 0.28),
              // Forehead
              const NormPoint(0.50, 0.26),
              // Right ear
              const NormPoint(0.62, 0.28),
              const NormPoint(0.78, 0.16),
              const NormPoint(0.76, 0.42),
              // Lower cheeks & chin arc
              ..._arc(0.50, 0.48, 0.26, 0.24, 10, 170, steps: 18),
              const NormPoint(0.24, 0.42),
            ],
            brush: BrushType.marker,
            widthPx: 13,
          ),
          // Happy cat eyes (^ ^)
          _makeStroke(
            Instrument.kitty,
            _arc(0.38, 0.44, 0.05, 0.04, 195, 345, steps: 8),
            brush: BrushType.pen,
            widthPx: 10,
          ),
          _makeStroke(
            Instrument.kitty,
            _arc(0.62, 0.44, 0.05, 0.04, 195, 345, steps: 8),
            brush: BrushType.pen,
            widthPx: 10,
          ),
          // Cute "w" cat mouth
          _makeStroke(
            Instrument.kitty,
            const [
              NormPoint(0.43, 0.55),
              NormPoint(0.465, 0.60),
              NormPoint(0.50, 0.54),
              NormPoint(0.535, 0.60),
              NormPoint(0.57, 0.55),
            ],
            brush: BrushType.pen,
            widthPx: 9,
          ),
          // Left & right whiskers
          _makeStroke(
            Instrument.chime,
            const [NormPoint(0.10, 0.47), NormPoint(0.27, 0.50)],
            brush: BrushType.pen,
            widthPx: 7,
          ),
          _makeStroke(
            Instrument.chime,
            const [NormPoint(0.10, 0.56), NormPoint(0.27, 0.55)],
            brush: BrushType.pen,
            widthPx: 7,
          ),
          _makeStroke(
            Instrument.chime,
            const [NormPoint(0.73, 0.50), NormPoint(0.90, 0.47)],
            brush: BrushType.pen,
            widthPx: 7,
          ),
          _makeStroke(
            Instrument.chime,
            const [NormPoint(0.73, 0.55), NormPoint(0.90, 0.56)],
            brush: BrushType.pen,
            widthPx: 7,
          ),
          // Purring bass wave underneath
          _makeStroke(
            Instrument.purrBass,
            _wave(0.12, 0.88, 0.84, 0.035, 3.0),
            brush: BrushType.paintbrush,
            widthPx: 12,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_pixel_kitty',
      title: 'Pixel Kitty',
      category: 'Cat',
      isHot: true,
      project: Project(
        id: 'tpl_pixel_kitty',
        title: 'Pixel Kitty',
        bpm: 132,
        rootMidi: 53,
        scale: MusicalScale.major,
        beats: const Beats(kick: true, snare: true, hiHat: true, arpeggio: true),
        showFilledCells: true,
        selectedInstrument: Instrument.kitty,
        background: const SolidColorBackground(colorValue: 0xFFFFF0F6),
        strokes: [
          // Pixel cat ears & head silhouette
          _makeStroke(
            Instrument.kitty,
            const [
              NormPoint(0.24, 0.46),
              NormPoint(0.24, 0.20),
              NormPoint(0.38, 0.32),
              NormPoint(0.62, 0.32),
              NormPoint(0.76, 0.20),
              NormPoint(0.76, 0.46),
              NormPoint(0.68, 0.64),
              NormPoint(0.32, 0.64),
              NormPoint(0.24, 0.46),
            ],
          ),
          // Pixel eyes & nose
          _makeStroke(
            Instrument.eightBit,
            const [NormPoint(0.38, 0.45), NormPoint(0.40, 0.45)],
          ),
          _makeStroke(
            Instrument.eightBit,
            const [NormPoint(0.60, 0.45), NormPoint(0.62, 0.45)],
          ),
          _makeStroke(
            Instrument.meow,
            const [
              NormPoint(0.46, 0.54),
              NormPoint(0.50, 0.51),
              NormPoint(0.54, 0.54),
            ],
          ),
          // Bouncy purr bassline
          _makeStroke(
            Instrument.purrBass,
            const [
              NormPoint(0.10, 0.82),
              NormPoint(0.30, 0.76),
              NormPoint(0.50, 0.82),
              NormPoint(0.70, 0.76),
              NormPoint(0.90, 0.82),
            ],
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_mushroom',
      title: 'Mushroom Pop',
      category: 'Doodle',
      isHot: true,
      project: Project(
        id: 'tpl_mushroom',
        title: 'Mushroom Pop',
        bpm: 122,
        rootMidi: 48,
        scale: MusicalScale.pentatonic,
        beats: const Beats(kick: true, snare: true, hiHat: true, bass: true),
        showFilledCells: false,
        selectedInstrument: Instrument.marimba,
        background: const SolidColorBackground(colorValue: 0xFFFFF9F0),
        strokes: [
          // Cap arc
          _makeStroke(
            Instrument.saxophone,
            [
              ..._arc(0.5, 0.38, 0.30, 0.22, 180, 360),
              const NormPoint(0.20, 0.38),
            ],
            brush: BrushType.marker,
            widthPx: 14,
          ),
          // Cap dots
          _makeStroke(
            Instrument.eightBit,
            const [NormPoint(0.36, 0.27), NormPoint(0.38, 0.27)],
            brush: BrushType.dotted,
            widthPx: 14,
          ),
          _makeStroke(
            Instrument.eightBit,
            const [NormPoint(0.50, 0.21), NormPoint(0.52, 0.21)],
            brush: BrushType.dotted,
            widthPx: 14,
          ),
          _makeStroke(
            Instrument.eightBit,
            const [NormPoint(0.64, 0.28), NormPoint(0.66, 0.28)],
            brush: BrushType.dotted,
            widthPx: 14,
          ),
          // Stem
          _makeStroke(
            Instrument.warmSynth,
            const [
              NormPoint(0.41, 0.40),
              NormPoint(0.39, 0.72),
              NormPoint(0.50, 0.75),
              NormPoint(0.61, 0.72),
              NormPoint(0.59, 0.40),
            ],
            brush: BrushType.pen,
            widthPx: 10,
          ),
          // Grass wave
          _makeStroke(
            Instrument.bass,
            _wave(0.10, 0.90, 0.80, 0.035, 3.0),
            brush: BrushType.paintbrush,
            widthPx: 12,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_saucer',
      title: 'Flying Saucer',
      category: 'Synth',
      isHot: true,
      project: Project(
        id: 'tpl_saucer',
        title: 'Flying Saucer',
        bpm: 132,
        rootMidi: 50,
        scale: MusicalScale.minorPentatonic,
        beats: const Beats(
          kick: true,
          hiHat: true,
          hiHatEighths: true,
          arpeggio: true,
        ),
        showFilledCells: false,
        selectedInstrument: Instrument.eightBit,
        background: const AssetPhotoBackground(
          path: 'background/bg_7.png',
          opacity: 0.45,
        ),
        strokes: [
          // Dome
          _makeStroke(
            Instrument.pluck,
            _arc(0.5, 0.36, 0.16, 0.14, 180, 360),
            brush: BrushType.pen,
            widthPx: 9,
          ),
          // Hull
          _makeStroke(
            Instrument.guitar,
            _arc(0.5, 0.40, 0.36, 0.09, 0, 360, steps: 28),
            brush: BrushType.marker,
            widthPx: 12,
          ),
          // Tractor beam
          _makeStroke(
            Instrument.chime,
            const [
              NormPoint(0.38, 0.50),
              NormPoint(0.24, 0.84),
            ],
            brush: BrushType.dotted,
            widthPx: 10,
          ),
          _makeStroke(
            Instrument.chime,
            const [
              NormPoint(0.62, 0.50),
              NormPoint(0.76, 0.84),
            ],
            brush: BrushType.dotted,
            widthPx: 10,
          ),
          // Beam sparkles
          _makeStroke(
            Instrument.bells,
            _wave(0.30, 0.70, 0.68, 0.05, 2.0),
            brush: BrushType.spray,
            widthPx: 22,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_sailboat',
      title: 'Sailboat Breeze',
      category: 'Chill',
      isHot: true,
      project: Project(
        id: 'tpl_sailboat',
        title: 'Sailboat Breeze',
        bpm: 108,
        rootMidi: 53,
        scale: MusicalScale.major,
        beats: const Beats(bass: true, hiHat: true),
        showFilledCells: false,
        selectedInstrument: Instrument.flute,
        background: const GradientBackground(
          startColorValue: 0xFFE3F7FF,
          endColorValue: 0xFFFFF5E4,
        ),
        strokes: [
          // Sail
          _makeStroke(
            Instrument.softKey,
            const [
              NormPoint(0.50, 0.16),
              NormPoint(0.74, 0.56),
              NormPoint(0.50, 0.56),
              NormPoint(0.50, 0.16),
            ],
            brush: BrushType.pen,
            widthPx: 9,
          ),
          // Second sail
          _makeStroke(
            Instrument.strings,
            const [
              NormPoint(0.46, 0.24),
              NormPoint(0.28, 0.54),
              NormPoint(0.46, 0.54),
            ],
            brush: BrushType.pencil,
            widthPx: 7,
          ),
          // Hull
          _makeStroke(
            Instrument.warmSynth,
            const [
              NormPoint(0.22, 0.60),
              NormPoint(0.78, 0.60),
              NormPoint(0.68, 0.72),
              NormPoint(0.32, 0.72),
              NormPoint(0.22, 0.60),
            ],
            brush: BrushType.marker,
            widthPx: 12,
          ),
          // Sea waves
          _makeStroke(
            Instrument.electronicBass,
            _wave(0.06, 0.94, 0.78, 0.04, 3.0),
            brush: BrushType.paintbrush,
            widthPx: 14,
          ),
          _makeStroke(
            Instrument.pluck,
            _wave(0.08, 0.92, 0.87, 0.03, 4.0),
            brush: BrushType.pen,
            widthPx: 8,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_pixel_arcade',
      title: '8-Bit Arcade',
      category: 'Pixel',
      isHot: true,
      project: Project(
        id: 'tpl_pixel_arcade',
        title: '8-Bit Arcade',
        bpm: 140,
        rootMidi: 52,
        scale: MusicalScale.minor,
        beats: const Beats(kick: true, snare: true, hiHat: true, clap: true),
        showFilledCells: true,
        selectedInstrument: Instrument.eightBit,
        background: const SolidColorBackground(colorValue: 0xFF1F1D36),
        strokes: [
          _makeStroke(
            Instrument.eightBit,
            const [
              NormPoint(0.08, 0.28),
              NormPoint(0.22, 0.28),
              NormPoint(0.32, 0.20),
              NormPoint(0.46, 0.34),
              NormPoint(0.62, 0.22),
              NormPoint(0.76, 0.28),
              NormPoint(0.90, 0.18),
            ],
          ),
          _makeStroke(
            Instrument.electronicBass,
            const [
              NormPoint(0.08, 0.78),
              NormPoint(0.30, 0.78),
              NormPoint(0.50, 0.72),
              NormPoint(0.72, 0.82),
              NormPoint(0.92, 0.74),
            ],
          ),
          _makeStroke(
            Instrument.marimba,
            const [
              NormPoint(0.18, 0.50),
              NormPoint(0.40, 0.44),
              NormPoint(0.66, 0.52),
              NormPoint(0.84, 0.44),
            ],
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_sunset_waves',
      title: 'Sunset Waves',
      category: 'Lofi',
      isHot: false,
      project: Project(
        id: 'tpl_sunset_waves',
        title: 'Sunset Waves',
        bpm: 96,
        rootMidi: 55,
        scale: MusicalScale.lydian,
        beats: const Beats(kick: true, snare: true, openHat: true, bass: true),
        showFilledCells: false,
        selectedInstrument: Instrument.softKey,
        background: const AssetPhotoBackground(
          path: 'background/bg_3.png',
          opacity: 0.55,
        ),
        strokes: [
          _makeStroke(
            Instrument.warmSynth,
            _arc(0.50, 0.34, 0.16, 0.16, 0, 360),
            brush: BrushType.paintbrush,
            widthPx: 14,
          ),
          _makeStroke(
            Instrument.softKey,
            _wave(0.08, 0.92, 0.56, 0.08, 2.0),
            brush: BrushType.pen,
            widthPx: 9,
          ),
          _makeStroke(
            Instrument.guitar,
            _wave(0.10, 0.90, 0.72, 0.06, 2.5),
            brush: BrushType.marker,
            widthPx: 11,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_starry_chimes',
      title: 'Starry Chimes',
      category: 'Dreamy',
      isHot: false,
      project: Project(
        id: 'tpl_starry_chimes',
        title: 'Starry Chimes',
        bpm: 112,
        rootMidi: 57,
        scale: MusicalScale.pentatonic,
        beats: const Beats(arpeggio: true),
        showFilledCells: false,
        selectedInstrument: Instrument.bells,
        background: const AssetPhotoBackground(
          path: 'background/bg_12.png',
          opacity: 0.5,
        ),
        strokes: [
          _makeStroke(
            Instrument.bells,
            const [
              NormPoint(0.15, 0.22),
              NormPoint(0.32, 0.36),
              NormPoint(0.50, 0.18),
              NormPoint(0.68, 0.34),
              NormPoint(0.85, 0.20),
            ],
            brush: BrushType.dotted,
            widthPx: 12,
          ),
          _makeStroke(
            Instrument.chime,
            _wave(0.12, 0.88, 0.52, 0.10, 1.5),
            brush: BrushType.spray,
            widthPx: 20,
          ),
          _makeStroke(
            Instrument.strings,
            const [
              NormPoint(0.16, 0.76),
              NormPoint(0.50, 0.70),
              NormPoint(0.84, 0.76),
            ],
            brush: BrushType.paintbrush,
            widthPx: 14,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_jazz_cat',
      title: 'Midnight Sax',
      category: 'Blues',
      isHot: false,
      project: Project(
        id: 'tpl_jazz_cat',
        title: 'Midnight Sax',
        bpm: 104,
        rootMidi: 50,
        scale: MusicalScale.blues,
        beats: const Beats(
          kick: true,
          snare: true,
          hiHat: true,
          openHat: true,
          bass: true,
        ),
        showFilledCells: false,
        selectedInstrument: Instrument.saxophone,
        background: const AssetPhotoBackground(
          path: 'background/bg_9.png',
          opacity: 0.4,
        ),
        strokes: [
          _makeStroke(
            Instrument.saxophone,
            const [
              NormPoint(0.12, 0.42),
              NormPoint(0.28, 0.30),
              NormPoint(0.45, 0.38),
              NormPoint(0.62, 0.24),
              NormPoint(0.78, 0.34),
              NormPoint(0.90, 0.28),
            ],
            brush: BrushType.marker,
            widthPx: 12,
          ),
          _makeStroke(
            Instrument.bass,
            const [
              NormPoint(0.12, 0.82),
              NormPoint(0.35, 0.74),
              NormPoint(0.60, 0.80),
              NormPoint(0.86, 0.72),
            ],
            brush: BrushType.pen,
            widthPx: 10,
          ),
        ],
      ),
    ),
    MelodyTemplate(
      id: 'tpl_pixel_heart',
      title: 'Pixel Heartbeat',
      category: 'Pixel',
      isHot: false,
      project: Project(
        id: 'tpl_pixel_heart',
        title: 'Pixel Heartbeat',
        bpm: 126,
        rootMidi: 48,
        scale: MusicalScale.major,
        beats: const Beats(kick: true, clap: true, hiHat: true),
        showFilledCells: true,
        selectedInstrument: Instrument.marimba,
        background: const SolidColorBackground(colorValue: 0xFFFFF1F3),
        strokes: [
          _makeStroke(
            Instrument.saxophone,
            const [
              NormPoint(0.50, 0.36),
              NormPoint(0.36, 0.24),
              NormPoint(0.22, 0.36),
              NormPoint(0.34, 0.56),
              NormPoint(0.50, 0.74),
              NormPoint(0.66, 0.56),
              NormPoint(0.78, 0.36),
              NormPoint(0.64, 0.24),
              NormPoint(0.50, 0.36),
            ],
          ),
          _makeStroke(
            Instrument.softKey,
            const [
              NormPoint(0.12, 0.84),
              NormPoint(0.88, 0.84),
            ],
          ),
        ],
      ),
    ),
  ];
}
