import 'dart:math' as math;
import 'dart:typed_data';

import '../../domain/models/beats.dart';
import '../../domain/models/scale.dart';
import 'delay_echo.dart';
import 'drum_voice.dart';
import 'voice.dart';

enum BeatSound {
  bass(null),
  kick(DrumKind.kick),
  snare(DrumKind.snare),
  clap(DrumKind.clap),
  tom(DrumKind.tom),
  hiHat(DrumKind.hiHat),
  openHat(DrumKind.openHat),
  arpeggio(null);

  const BeatSound(this.drum);
  final DrumKind? drum;
}

class BeatPattern {
  const BeatPattern._();

  static const int stepsPerBeat = 3;
  static const int fineTicksPerStep = 2;
  static const int _arpeggioSemitonesUp = 24;

  static const List<int> _majorArp = [0, 4, 7, 9, 12, 9, 7, 4];
  static const List<int> _minorArp = [0, 3, 7, 10, 12, 10, 7, 3];
  static const List<int> _harmonicMinorArp = [0, 3, 7, 11, 12, 11, 7, 3];

  static List<BeatSound> soundsAtStep(Beats beats, int step) {
    final out = <BeatSound>[];
    if (step % 3 == 0) {
      final beat = step ~/ 3;
      if (beats.bass) out.add(BeatSound.bass);
      if (beats.kick && beat % 2 == 0) out.add(BeatSound.kick);
      if (beats.snare && beat % 2 == 1) out.add(BeatSound.snare);
      if (beats.clap && beat % 2 == 1) out.add(BeatSound.clap);
      if (beats.tom && beat % 8 == 7) out.add(BeatSound.tom);
    }
    if (beats.hiHat && !beats.hiHatEighths) {
      out.add(BeatSound.hiHat);
    }
    if (beats.openHat && step % 6 == 2) {
      out.add(BeatSound.openHat);
    }
    if (beats.arpeggio) {
      out.add(BeatSound.arpeggio);
    }
    return out;
  }

  static bool eighthHatAt(Beats beats, int fineTick) =>
      beats.hiHat && beats.hiHatEighths && fineTick % 3 == 0;

  static List<BeatSound> soundsAtFineTick(Beats beats, int fineTick) {
    final base = fineTick % 2 == 0
        ? soundsAtStep(beats, fineTick ~/ 2)
        : <BeatSound>[];
    if (eighthHatAt(beats, fineTick)) {
      return [...base, BeatSound.hiHat];
    }
    return base;
  }

  static int arpeggioMidi(MusicalScale scale, int rootMidi, int step) {
    final intervals = _intervalsFor(scale);
    return rootMidi + _arpeggioSemitonesUp + intervals[step % intervals.length];
  }

  static List<int> _intervalsFor(MusicalScale scale) {
    switch (scale) {
      case MusicalScale.minorPentatonic:
      case MusicalScale.minor:
      case MusicalScale.dorian:
      case MusicalScale.phrygian:
      case MusicalScale.blues:
        return _minorArp;
      case MusicalScale.harmonicMinor:
        return _harmonicMinorArp;
      case MusicalScale.pentatonic:
      case MusicalScale.major:
      case MusicalScale.chromatic:
      case MusicalScale.lydian:
      case MusicalScale.mixolydian:
        return _majorArp;
    }
  }
}

class BeatVoice implements AudioSource {
  BeatVoice({
    required this.sampleRate,
    required double decaySeconds,
    required this.secondHarmonic,
    required this.gain,
  }) : _decay = math.exp(-1.0 / (sampleRate * decaySeconds));

  static const double _twoPi = 2.0 * math.pi;
  static const double _silence = 1.0e-4;

  final int sampleRate;
  final double secondHarmonic;
  final double gain;
  final double _decay;

  double frequency = 130.81278265;
  double _env = 0.0;
  double _phase = 0.0;

  @override
  bool get isFinished => _env < _silence;

  void trigger() {
    _env = 1.0;
  }

  void reset() {
    _env = 0.0;
    _phase = 0.0;
  }

  double next() {
    if (isFinished) return 0.0;
    _phase = (_phase + (frequency * _twoPi) / sampleRate) % _twoPi;
    final s = math.sin(_phase) + secondHarmonic * math.sin(2.0 * _phase);
    final out = s * _env * gain;
    _env *= _decay;
    return out;
  }

  @override
  void render(Float32List out, int offset, int count) {
    final end = offset + count;
    while (offset < end) {
      out[offset] += next();
      offset++;
    }
  }
}

class BeatSchedule {
  const BeatSchedule._({
    required this.beats,
    required this.bassHz,
    required this.soundsByFineTick,
    required this.arpeggioHzByStep,
  });

  final Beats beats;
  final double bassHz;
  final List<List<BeatSound>> soundsByFineTick;
  final List<double> arpeggioHzByStep;

  static final BeatSchedule silent = build(
    beats: const Beats(),
    rootMidi: 48,
    scale: MusicalScale.pentatonic,
    steps: 1,
  );

  static double midiToHz(int midi) =>
      math.pow(2.0, (midi - 69) / 12.0).toDouble() * 440.0;

  static BeatSchedule build({
    required Beats beats,
    required int rootMidi,
    required MusicalScale scale,
    required int steps,
  }) {
    final safeSteps = steps < 1 ? 1 : steps;
    final fineTicks = safeSteps * 2;
    final byTick = List<List<BeatSound>>.generate(
      fineTicks,
      (t) => BeatPattern.soundsAtFineTick(beats, t),
    );
    final arpHz = List<double>.generate(
      safeSteps,
      (s) => midiToHz(BeatPattern.arpeggioMidi(scale, rootMidi, s)),
    );
    return BeatSchedule._(
      beats: beats,
      bassHz: midiToHz(rootMidi),
      soundsByFineTick: byTick,
      arpeggioHzByStep: arpHz,
    );
  }

  List<BeatSound> soundsAt(int fineTick) {
    if (fineTick < 0 || fineTick >= soundsByFineTick.length) return const [];
    return soundsByFineTick[fineTick];
  }

  double arpeggioHzAt(int fineTick) {
    final step = fineTick ~/ 2;
    if (step < 0 || step >= arpeggioHzByStep.length) return bassHz;
    return arpeggioHzByStep[step];
  }
}

class BeatGenerator {
  BeatGenerator(int sampleRate)
      : _bass = BeatVoice(
          sampleRate: sampleRate,
          decaySeconds: 0.24,
          secondHarmonic: 0.45,
          gain: 0.62,
        ),
        _arpeggio = BeatVoice(
          sampleRate: sampleRate,
          decaySeconds: 0.09,
          secondHarmonic: 0.5,
          gain: 0.17,
        ),
        _drums = DrumKind.values
            .map((k) => DrumVoice(k, sampleRate))
            .toList(growable: false),
        _arpEcho = DelayLine(sampleRate),
        _arpTailFrames = sampleRate * 3;

  final BeatVoice _bass;
  final BeatVoice _arpeggio;
  final List<DrumVoice> _drums;
  final DelayLine _arpEcho;
  final int _arpTailFrames;

  int _arpTail = 0;
  BeatSchedule schedule = BeatSchedule.silent;

  bool get isSilent {
    if (!_bass.isFinished || !_arpeggio.isFinished || _arpTail != 0) {
      return false;
    }
    for (final d in _drums) {
      if (!d.isFinished) return false;
    }
    return true;
  }

  void onFineTick(int fineTick) {
    final s = schedule;
    for (final sound in s.soundsAt(fineTick)) {
      if (sound == BeatSound.bass) {
        _bass.trigger();
      } else if (sound == BeatSound.arpeggio) {
        _arpeggio.frequency = s.arpeggioHzAt(fineTick);
        _arpeggio.trigger();
        _arpTail = _arpTailFrames;
      } else if (sound.drum != null) {
        _drums[sound.drum!.index].trigger();
      }
    }
  }

  void reset() {
    _bass.reset();
    _arpeggio.reset();
    for (final d in _drums) {
      d.reset();
    }
    _clearArpEcho();
  }

  void render(Float32List out, int offset, int count) {
    final s = schedule;
    final b = s.beats;
    if (b.bass) {
      _bass.frequency = s.bassHz;
      _bass.render(out, offset, count);
    } else {
      _bass.reset();
    }
    _renderDrum(DrumKind.kick, b.kick, out, offset, count);
    _renderDrum(DrumKind.snare, b.snare, out, offset, count);
    _renderDrum(DrumKind.clap, b.clap, out, offset, count);
    _renderDrum(DrumKind.hiHat, b.hiHat, out, offset, count);
    _renderDrum(DrumKind.openHat, b.openHat, out, offset, count);
    _renderDrum(DrumKind.tom, b.tom, out, offset, count);

    if (b.arpeggio) {
      _renderArpeggio(out, offset, count);
    } else {
      _arpeggio.reset();
      if (_arpTail > 0) _clearArpEcho();
    }
  }

  void _renderDrum(
    DrumKind kind,
    bool on,
    Float32List out,
    int offset,
    int count,
  ) {
    final voice = _drums[kind.index];
    if (on) {
      voice.render(out, offset, count);
    } else {
      voice.reset();
    }
  }

  void _renderArpeggio(Float32List out, int offset, int count) {
    final end = offset + count;
    while (offset < end) {
      if (_arpeggio.isFinished && _arpTail == 0) return;
      final dry = _arpeggio.next();
      out[offset] += dry + (_arpEcho.tick(dry) * DelayLine.wet);
      if (_arpeggio.isFinished && _arpTail > 0) {
        _arpTail--;
      }
      offset++;
    }
  }

  void _clearArpEcho() {
    _arpEcho.reset();
    _arpTail = 0;
  }
}
