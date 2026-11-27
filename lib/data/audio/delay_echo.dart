import 'dart:math' as math;
import 'dart:typed_data';

class DelayLine {
  DelayLine(int sampleRate)
      : _buffer = Float32List(math.max((0.3 * sampleRate).toInt(), 1)),
        _highPassCoef =
            1.0 - math.exp((-2.0 * math.pi * 220.0) / sampleRate),
        _lowPassCoef =
            1.0 - math.exp((-2.0 * math.pi * 3200.0) / sampleRate);

  static const double wet = 0.18;
  static const double _feedback = 0.3;

  final Float32List _buffer;
  final double _highPassCoef;
  final double _lowPassCoef;

  int _pos = 0;
  double _low = 0.0;
  double _band = 0.0;

  void reset() {
    _buffer.fillRange(0, _buffer.length, 0.0);
    _pos = 0;
    _low = 0.0;
    _band = 0.0;
  }

  double tick(double dry) {
    final delayed = _buffer[_pos];
    final input = dry + (delayed * _feedback);
    _low += (input - _low) * _highPassCoef;
    _band += ((input - _low) - _band) * _lowPassCoef;
    _buffer[_pos] = _band;
    _pos = (_pos + 1) % _buffer.length;
    return delayed;
  }
}

class Echo {
  Echo(int sampleRate)
      : _line = DelayLine(sampleRate),
        _tailFrames = sampleRate * 3;

  static const double _inputThreshold = 1.0e-6;

  final DelayLine _line;
  final int _tailFrames;
  int _remaining = 0;

  bool get isIdle => _remaining == 0;

  void reset() {
    _line.reset();
    _remaining = 0;
  }

  void process(Float32List out, int offset, int count) {
    final end = offset + count;
    while (offset < end) {
      final dry = out[offset];
      if (dry.abs() > _inputThreshold) {
        _remaining = _tailFrames;
      }
      if (_remaining != 0) {
        out[offset] = dry + (_line.tick(dry) * DelayLine.wet);
        _remaining--;
        if (_remaining == 0) {
          reset();
        }
      }
      offset++;
    }
  }
}
