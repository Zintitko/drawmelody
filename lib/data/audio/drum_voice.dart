import 'dart:math' as math;
import 'dart:typed_data';

import 'voice.dart';

enum DrumKind {
  kick(0.09),
  snare(0.045),
  clap(0.065),
  hiHat(0.012),
  openHat(0.16),
  tom(0.13);

  const DrumKind(this.decaySeconds);
  final double decaySeconds;
}

class DrumVoice implements AudioSource {
  DrumVoice(this.kind, this.sampleRate)
      : decay = math.exp(-1.0 / (sampleRate * kind.decaySeconds)),
        glideCoef = 1.0 - math.exp(-1.0 / (sampleRate * _pitchGlideS));

  static const double _twoPi = 2.0 * math.pi;
  static const double _silence = 1.0e-4;
  static const double _pitchGlideS = 0.018;
  static const double _startPitchHz = 180.0;
  static const int _lcgMul = 1664525;
  static const int _lcgAdd = 1013904223;
  static const int _initialSeed = 625341585;
  static const double _noiseScale = 1.1920928955078125e-7;

  final DrumKind kind;
  final int sampleRate;
  final double decay;
  final double glideCoef;

  double env = 0.0;
  double phase = 0.0;
  double pitch = _startPitchHz;
  double lastNoise = 0.0;
  int noiseSeed = _initialSeed;
  int frame = 0;

  @override
  bool get isFinished => env < _silence;

  void trigger() {
    env = 1.0;
    if (kind != DrumKind.hiHat && kind != DrumKind.openHat) {
      phase = 0.0;
    }
    pitch = _startPitchHz;
    frame = 0;
  }

  void reset() {
    env = 0.0;
    phase = 0.0;
    lastNoise = 0.0;
    noiseSeed = _initialSeed;
    frame = 0;
  }

  @override
  void render(Float32List out, int offset, int count) {
    final end = offset + count;
    while (offset < end && !isFinished) {
      final s = _sample();
      out[offset] += (s * env);
      env *= decay;
      frame++;
      offset++;
    }
  }

  double _sample() {
    switch (kind) {
      case DrumKind.kick:
        return _pitchedBody(48.0, 0.15) * 1.1;
      case DrumKind.tom:
        return _pitchedBody(90.0, 0.22) * 0.85;
      case DrumKind.snare:
      case DrumKind.clap:
      case DrumKind.hiHat:
      case DrumKind.openHat:
        return _noisy();
    }
  }

  double _pitchedBody(double endHz, double secondHarmonic) {
    pitch += (endHz - pitch) * glideCoef;
    phase = (phase + (pitch * _twoPi) / sampleRate) % _twoPi;
    return math.sin(phase) + math.sin(2.0 * phase) * secondHarmonic;
  }

  double _noisy() {
    noiseSeed = ((noiseSeed * _lcgMul) + _lcgAdd) & 0xFFFFFFFF;
    final n = ((noiseSeed >>> 8) * _noiseScale) - 1.0;
    final hp = n - lastNoise;
    double result;
    switch (kind) {
      case DrumKind.snare:
        phase = (phase + (190.0 * _twoPi) / sampleRate) % _twoPi;
        result = (math.sin(phase) * 0.16) + (0.2 * n);
      case DrumKind.clap:
        result = hp * 0.22 * _clapFlutter();
      case DrumKind.hiHat:
        result = hp * 0.26;
      case DrumKind.openHat:
        result = hp * 0.16;
      case DrumKind.kick:
      case DrumKind.tom:
        result = 0.0;
    }
    lastNoise = n;
    return result;
  }

  double _clapFlutter() {
    final t = frame / sampleRate;
    return (t >= 0.025 || ((t * 120.0).toInt() % 2 != 1)) ? 1.0 : 0.35;
  }
}
