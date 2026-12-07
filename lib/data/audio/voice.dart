import 'dart:math' as math;
import 'dart:typed_data';

import '../../domain/models/instrument.dart';

abstract interface class AudioSource {
  bool get isFinished;
  void render(Float32List out, int offset, int count);
}

class Voice implements AudioSource {
  Voice({
    required this.instrument,
    required double frequency,
    required int holdFrames,
    required double velocity,
    required this.sampleRate,
  })  : freq = frequency.clamp(1.0, sampleRate * _nyquistSafe),
        holdFrames = holdFrames < 1 ? 1 : holdFrames,
        percussive = instrument.decay > 0.0 {
    phaseInc = freq / sampleRate;
    attackCoef = 1.0 - math.exp(-1.0 / (sampleRate * instrument.attack));
    releaseCoef = 1.0 - math.exp(-1.0 / (sampleRate * _releaseTime()));
    brightAttackCoef = 1.0 - math.exp(-1.0 / (sampleRate * _brightAttackS));
    brightDecay =
        percussive ? math.exp(-1.0 / (sampleRate * instrument.decay)) : 1.0;
    ampDecay =
        percussive ? math.exp(-1.0 / (sampleRate * instrument.decay)) : 1.0;
    pickDecay = math.exp(-1.0 / (sampleRate * _pickDecayS));
    vibratoInc = _vibratoHz / sampleRate;
    level = velocity * _baseLevel * instrument.gain * _pitchCompensation(freq);

    final partialLimit = sampleRate * _nyquistSafe;
    bellsP2 = _bellRatio2 * freq < partialLimit;
    bellsP3 = _bellRatio3 * freq < partialLimit;
    chimeP2 = _chimeRatio2 * freq < partialLimit;
    chimeP3 = _chimeRatio3 * freq < partialLimit;
    harmonic3Ok = 3.0 * freq < partialLimit;
    harmonic4Ok = 4.0 * freq < partialLimit;
    harmonic5Ok = 5.0 * freq < partialLimit;
    svfMaxHz = sampleRate * 0.20;

    final omega =
        (math.min(instrument.cutoffHz, partialLimit) * 2.0 * math.pi) /
            sampleRate;
    final cosW = math.cos(omega);
    final sinW = math.sin(omega) / (math.pow(10.0, 0.035) * 2.0);
    final a0 = 1.0 + sinW;
    final oneMinusCos = 1.0 - cosW;
    b0 = (oneMinusCos / 2.0) / a0;
    b1 = oneMinusCos / a0;
    b2 = b0;
    a1 = (-2.0 * cosW) / a0;
    a2 = (1.0 - sinW) / a0;

    brightRising = percussive;
    // Deterministic noise seed from frequency bits.
    final bd = ByteData(8)..setFloat64(0, freq, Endian.big);
    final bits = bd.getInt64(0, Endian.big);
    noiseSeed = ((bits ^ 0x5DEECE66D) & 0xFFFFFFFF);
  }

  static const double _twoPi = 2.0 * math.pi;
  static const double _nyquistSafe = 0.45;
  static const double _silence = 1.0e-6;
  static const double _baseLevel = 0.35;
  static const double _brightAttackS = 0.006;
  static const double _brightOvershoot = 1.06;
  static const double _pickDecayS = 0.025;
  static const double _sustainReleaseS = 0.15;
  static const double _vibratoHz = 4.5;
  static const double _vibratoDelayS = 0.15;
  static const double _vibratoFade = 3.0;
  static const double _fluteVibrato = 0.003;
  static const double _reedVibrato = 0.002;
  static const double _meowVibrato = 0.0065;
  static const double _kittyVibrato = 0.008;
  static const double _keysDetune = 1.002;
  static const double _stringsDetune = 1.008;
  static const double _bellRatio2 = 2.756;
  static const double _bellRatio3 = 4.05;
  static const double _chimeRatio2 = 3.984;
  static const double _chimeRatio3 = 5.42;
  static const int _lcgMul = 1664525;
  static const int _lcgAdd = 1013904223;

  final Instrument instrument;
  final int sampleRate;
  final double freq;
  final int holdFrames;
  final bool percussive;

  late final double phaseInc;
  late final double attackCoef;
  late final double releaseCoef;
  late final double brightAttackCoef;
  late final double brightDecay;
  late final double ampDecay;
  late final double pickDecay;
  late final double vibratoInc;
  late final double level;

  late final bool bellsP2;
  late final bool bellsP3;
  late final bool chimeP2;
  late final bool chimeP3;
  late final bool harmonic3Ok;
  late final bool harmonic4Ok;
  late final bool harmonic5Ok;
  late final double svfMaxHz;

  late final double b0;
  late final double b1;
  late final double b2;
  late final double a1;
  late final double a2;

  bool brightRising = false;
  double bright = 0.0;
  double decayAmp = 1.0;
  double pick = 1.0;
  double env = 0.0;
  double phase = 0.0;
  double phase2 = 0.0;
  double phase3 = 0.0;
  double z1 = 0.0;
  double z2 = 0.0;
  double svfLow = 0.0;
  double svfBand = 0.0;
  int frame = 0;
  int noiseSeed = 625341585;
  bool _finished = false;

  @override
  bool get isFinished => _finished;

  @override
  void render(Float32List out, int offset, int count) {
    if (_finished) return;
    final end = offset + count;
    while (offset < end) {
      _advanceBright();
      final osc = _oscillator();
      final filtered = (b0 * osc) + z1;
      z1 = ((b1 * osc) - (a1 * filtered)) + z2;
      z2 = (b2 * osc) - (a2 * filtered);

      final target = frame < holdFrames ? level : 0.0;
      env += (target - env) * (target > env ? attackCoef : releaseCoef);
      if (percussive) {
        decayAmp *= ampDecay;
      }

      out[offset] += (filtered * env * decayAmp);
      frame++;
      if (frame >= holdFrames && env * decayAmp < _silence) {
        _finished = true;
        return;
      }
      offset++;
    }
  }

  void _advanceBright() {
    if (brightRising) {
      bright += (_brightOvershoot - bright) * brightAttackCoef;
      if (bright >= 1.0) {
        bright = 1.0;
        brightRising = false;
      }
    } else {
      bright *= brightDecay;
    }
  }

  /// Chamberlin 2-pole resonant formant bandpass + warm fundamental mix to
  /// sculpt glottal harmonics into a feline "m-ee-aa-ow" / "mew" vowel sweep.
  double _applyCatFormant(double glottal, double formantHz, double qDamp) {
    final fc = formantHz.clamp(180.0, svfMaxHz);
    final f = 2.0 * math.sin(math.pi * fc / sampleRate);
    svfLow += f * svfBand;
    final high = glottal - svfLow - (qDamp * svfBand);
    svfBand += f * high;
    return (glottal * 0.34) + (svfBand * 0.78);
  }

  double _glottalPulse(double rad) {
    double s = math.sin(rad) + (math.sin(2.0 * rad) * 0.60);
    if (harmonic3Ok) s += math.sin(3.0 * rad) * 0.40;
    if (harmonic4Ok) s += math.sin(4.0 * rad) * 0.25;
    if (harmonic5Ok) s += math.sin(5.0 * rad) * 0.15;
    return s * 0.62;
  }

  double _oscillator() {
    double inc = phaseInc;
    final wave = instrument.wave;
    final t = frame / sampleRate;

    if (wave == Wave.flute || wave == Wave.reed) {
      phase2 = (phase2 + vibratoInc) % 1.0;
      final depth = wave == Wave.reed ? _reedVibrato : _fluteVibrato;
      final ramp =
          ((t - _vibratoDelayS) * _vibratoFade).clamp(0.0, 1.0);
      inc *= (depth * ramp * math.sin(phase2 * _twoPi)) + 1.0;
    } else if (wave == Wave.meow) {
      // Feline "m-ee-ya-ow" pitch glide: upward onset scoop + arch + vocal vibrato
      phase2 = (phase2 + (5.4 / sampleRate)) % 1.0;
      final scoop = -0.095 * math.exp(-t / 0.032);
      final arch = 0.042 * math.sin((t / 0.22).clamp(0.0, 1.0) * math.pi);
      final vib = _meowVibrato *
          ((t - 0.06) * 4.0).clamp(0.0, 1.0) *
          math.sin(phase2 * _twoPi);
      inc *= (1.0 + scoop + arch + vib);
    } else if (wave == Wave.kitty) {
      // Cute kitten "mew!" chirp: quick upward pitch chirp + bright shimmer vibrato
      phase2 = (phase2 + (6.3 / sampleRate)) % 1.0;
      final scoop = -0.125 * math.exp(-t / 0.020);
      final chirp = 0.055 * math.sin((t / 0.15).clamp(0.0, 1.0) * math.pi);
      final vib = _kittyVibrato *
          ((t - 0.04) * 5.0).clamp(0.0, 1.0) *
          math.sin(phase2 * _twoPi);
      inc *= (1.0 + scoop + chirp + vib);
    }

    phase = (phase + inc) % 1.0;
    final rad = phase * _twoPi;

    switch (wave) {
      case Wave.meow:
        // Vowel sweep: "mee" (1850 Hz) -> "yaa" (2350 Hz) -> "oww" (760 Hz)
        final open = math.sin((t / 0.12).clamp(0.0, 1.0) * math.pi);
        final close = math.exp(-t / 0.19);
        final formantHz = 740.0 + (1150.0 * close) + (560.0 * open);
        final glottal = _glottalPulse(rad) + (_noise() * 0.018);
        return _applyCatFormant(glottal, formantHz, 0.36);
      case Wave.kitty:
        // Baby kitten vowel sweep: "mii" (2600 Hz) -> "ew!" (1150 Hz)
        final open = math.sin((t / 0.09).clamp(0.0, 1.0) * math.pi);
        final close = math.exp(-t / 0.14);
        final formantHz = 1080.0 + (1420.0 * close) + (620.0 * open);
        final glottal = _glottalPulse(rad) + (_noise() * 0.022);
        return _applyCatFormant(glottal, formantHz, 0.34);
      case Wave.purrBass:
        // Warm sub-bass modulated by a 25 Hz feline purr flutter
        phase3 = (phase3 + 0.5 * inc) % 1.0;
        final purrLfo = 0.5 + (0.5 * math.sin(t * _twoPi * 25.0));
        final purrAmp = 0.74 + (0.26 * purrLfo);
        final body = (math.sin(rad) * 0.60) +
            (math.sin(phase3 * _twoPi) * 0.34) +
            (_triangle(phase) * 0.22) +
            (bright * 0.14 * math.sin(2.0 * rad)) +
            (_noise() * 0.028 * purrLfo);
        return body * purrAmp;
      case Wave.keys:
        phase2 = (phase2 + inc * _keysDetune) % 1.0;
        return math.sin(rad) +
            math.sin(phase2 * _twoPi) * 0.17 +
            bright * (math.sin(2.0 * rad) * 0.28 + math.sin(3.0 * rad) * 0.12);
      case Wave.pluck:
        return _triangle(phase) * 0.75 +
            bright *
                (math.sin(2.0 * rad) * 0.18 +
                    math.sin(3.0 * rad) * 0.09 +
                    _noise() * 0.07);
      case Wave.bells:
        phase2 = (phase2 + _bellRatio2 * inc) % 1.0;
        phase3 = (phase3 + _bellRatio3 * inc) % 1.0;
        final p2 = bellsP2 ? bright * 0.3 * math.sin(phase2 * _twoPi) : 0.0;
        final p3 = bellsP3 ? bright * 0.15 * math.sin(phase3 * _twoPi) : 0.0;
        return math.sin(rad) * 0.72 + p2 + p3;
      case Wave.marimba:
        return math.sin(rad) +
            bright * 0.28 * math.sin(4.0 * rad) +
            bright * 0.04 * _noise();
      case Wave.flute:
        return math.sin(rad) +
            math.sin(2.0 * rad) * 0.08 +
            _noise() * 0.012;
      case Wave.detunedTri:
        phase2 = (phase2 + inc * _stringsDetune) % 1.0;
        final tri = (_triangle(phase) + _triangle(phase2)) * 0.5;
        return instrument == Instrument.strings ? tri + _noise() * 0.01 : tri;
      case Wave.chime:
        phase2 = (phase2 + _chimeRatio2 * inc) % 1.0;
        phase3 = (phase3 + _chimeRatio3 * inc) % 1.0;
        final p2 = chimeP2 ? bright * 0.23 * math.sin(phase2 * _twoPi) : 0.0;
        final p3 = chimeP3 ? bright * 0.1 * math.sin(phase3 * _twoPi) : 0.0;
        return math.sin(rad) * 0.8 + p2 + p3;
      case Wave.bass:
        return math.sin(rad) +
            math.sin(2.0 * rad) * 0.2 +
            bright * 0.1 * math.sin(3.0 * rad);
      case Wave.square:
        return _square(phase, inc);
      case Wave.subBass:
        phase3 = (phase3 + 0.5 * inc) % 1.0;
        return math.sin(rad) * 0.62 +
            math.sin(phase3 * _twoPi) * 0.3 +
            _square(phase, inc) * 0.18;
      case Wave.guitar:
        final p = pick;
        pick *= pickDecay;
        return _triangle(phase) * 0.7 +
            math.sin(rad) * 0.28 +
            p * (math.sin(2.0 * rad) * 0.22 + math.sin(3.0 * rad) * 0.1);
      case Wave.reed:
        return math.sin(rad) +
            math.sin(2.0 * rad) * 0.43 +
            math.sin(3.0 * rad) * 0.19 +
            _noise() * 0.025;
    }
  }

  double _releaseTime() {
    if (percussive) {
      return (instrument.decay * 0.22).clamp(0.08, 0.55);
    }
    return _sustainReleaseS;
  }

  double _polyBlep(double t, double dt) {
    if (t < dt) {
      final d = t / dt;
      return (2.0 * d) - (d * d) - 1.0;
    }
    if (t <= 1.0 - dt) return 0.0;
    final d = (t - 1.0) / dt;
    return (d * d) + (2.0 * d) + 1.0;
  }

  double _square(double ph, double inc) {
    return ((ph < 0.5 ? 1.0 : -1.0) + _polyBlep(ph, inc)) -
        _polyBlep((ph + 0.5) % 1.0, inc);
  }

  double _triangle(double ph) => (4.0 * (ph - 0.5).abs()) - 1.0;

  double _noise() {
    noiseSeed = ((noiseSeed * _lcgMul) + _lcgAdd) & 0xFFFFFFFF;
    return ((noiseSeed >>> 8) / 8388608.0) - 1.0;
  }

  double _pitchCompensation(double hz) {
    if (hz < 330.0) {
      return math.min(2.2, math.pow(330.0 / hz, 0.45).toDouble());
    }
    if (hz > 1400.0) {
      return math.pow(1400.0 / hz, 0.12).toDouble();
    }
    return 1.0;
  }
}
