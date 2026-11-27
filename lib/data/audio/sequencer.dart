import 'dart:math' as math;
import 'dart:typed_data';

import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';
import 'beat_engine.dart';
import 'delay_echo.dart';
import 'voice.dart';

class Mixer {
  Mixer({this.maxVoices = 48});

  final int maxVoices;
  final List<AudioSource> _voices = [];

  bool get isSilent => _voices.isEmpty;

  void add(AudioSource voice) {
    if (_voices.length >= maxVoices) {
      _voices.removeAt(0);
    }
    _voices.add(voice);
  }

  void clear() => _voices.clear();

  void render(Float32List out, int offset, int count) {
    int i = 0;
    while (i < _voices.length) {
      final v = _voices[i];
      v.render(out, offset, count);
      if (v.isFinished) {
        _voices.removeAt(i);
      } else {
        i++;
      }
    }
  }
}

class _Trigger {
  const _Trigger(this.instrument, this.frequency, this.lengthSteps);
  final Instrument instrument;
  final double frequency;
  final int lengthSteps;
}

class _Arrangement {
  _Arrangement({
    required this.steps,
    required this.loopFrames,
    required this.byStep,
    required this.beats,
  }) : fineTicks = steps * 2;

  final int steps;
  final int loopFrames;
  final List<List<_Trigger>> byStep;
  final BeatSchedule beats;
  final int fineTicks;

  int get stepFrames => loopFrames ~/ steps;
  int stepStart(int step) => (step * loopFrames) ~/ steps;
  int fineTickStart(int tick) => (tick * loopFrames) ~/ fineTicks;
}

class Sequencer {
  Sequencer({
    required this.sampleRate,
    this.looping = true,
  })  : _mixer = Mixer(),
        _echo = Echo(sampleRate),
        _beats = BeatGenerator(sampleRate) {
    _arrangement = _arrange(const Project());
  }

  static const double _noteVelocity = 0.8;
  static const double _secondsPerMinute = 60.0;

  final int sampleRate;
  final bool looping;
  final Mixer _mixer;
  final Echo _echo;
  final BeatGenerator _beats;

  late _Arrangement _arrangement;
  bool _playing = false;
  bool _finishing = false;
  int _position = 0;
  int _nextStep = 0;
  int _nextFineTick = 0;
  int _lastLoopFrames = 0;
  int _lastSteps = 0;

  bool get isPlaying => _playing;
  bool get isTailSounding => _finishing;
  int get loopFrames => _arrangement.loopFrames;
  int get position => _position;

  double get progress {
    final total = _arrangement.loopFrames;
    if (total <= 0) return 0.0;
    return (_position / total).clamp(0.0, 1.0);
  }

  static double safeBpm(double bpm) =>
      bpm.isNaN ? Project.defaultBpm : bpm.clamp(Project.minBpm, Project.maxBpm);

  static double loopSeconds(double bpm, int steps) =>
      (steps * _secondsPerMinute) / (3.0 * safeBpm(bpm));

  static double midiToHz(int midi) =>
      math.pow(2.0, (midi - 69) / 12.0).toDouble() * 440.0;

  static double softClip(double x) => x / (x.abs() + 1.0);

  void setProject(Project project) {
    _arrangement = _arrange(project);
  }

  void triggerPreview(Instrument instrument, int midiNote) {
    _mixer.add(
      Voice(
        instrument: instrument,
        frequency: midiToHz(midiNote),
        holdFrames: (sampleRate * 0.22).round(),
        velocity: 0.75,
        sampleRate: sampleRate,
      ),
    );
  }

  void start() {
    _clearSound();
    _rewind(_arrangement);
    _finishing = false;
    _playing = true;
  }

  void stop() {
    _playing = false;
    _finishing = false;
    _clearSound();
  }

  void render(Float32List out, int count) {
    out.fillRange(0, count, 0.0);
    int i = 0;
    while (i < count) {
      final a = _arrangement;
      _beats.schedule = a.beats;
      if (!_playing) {
        _mix(out, i, count - i);
        if (_finishing && _mixer.isSilent && _beats.isSilent && _echo.isIdle) {
          _finishing = false;
        }
        return;
      }
      _syncToArrangement(a);
      _triggerDueEvents(a);
      final untilNext = math.max(_nextEventFrame(a) - _position, 1);
      final chunk = math.min(untilNext, count - i);
      _mix(out, i, chunk);
      _position += chunk;
      i += chunk;
      if (_position >= a.loopFrames) {
        _onLoopEnd(a);
      }
    }
  }

  void _syncToArrangement(_Arrangement a) {
    if (a.loopFrames == _lastLoopFrames && a.steps == _lastSteps) return;
    if (_lastLoopFrames > 0) {
      _position = (_position * a.loopFrames) ~/ _lastLoopFrames;
    }
    if (a.steps == _lastSteps) {
      final nextS =
          _nextStep < a.steps ? a.stepStart(_nextStep) : a.loopFrames;
      final nextF = _nextFineTick < a.fineTicks
          ? a.fineTickStart(_nextFineTick)
          : a.loopFrames;
      _position = math.min(_position, math.min(nextS, nextF));
    } else {
      int ns = a.steps;
      for (int s = 0; s < a.steps; s++) {
        if (a.stepStart(s) >= _position) {
          ns = s;
          break;
        }
      }
      _nextStep = ns;
      int nf = a.fineTicks;
      for (int t = 0; t < a.fineTicks; t++) {
        if (a.fineTickStart(t) >= _position) {
          nf = t;
          break;
        }
      }
      _nextFineTick = nf;
    }
    _lastLoopFrames = a.loopFrames;
    _lastSteps = a.steps;
    if (_position >= a.loopFrames) {
      _onLoopEnd(a);
    }
  }

  void _triggerDueEvents(_Arrangement a) {
    while (_nextStep < a.steps && a.stepStart(_nextStep) <= _position) {
      _triggerStep(a, _nextStep);
      _nextStep++;
    }
    while (_nextFineTick < a.fineTicks &&
        a.fineTickStart(_nextFineTick) <= _position) {
      _beats.onFineTick(_nextFineTick);
      _nextFineTick++;
    }
  }

  int _nextEventFrame(_Arrangement a) {
    final nextS = _nextStep < a.steps ? a.stepStart(_nextStep) : a.loopFrames;
    final nextF = _nextFineTick < a.fineTicks
        ? a.fineTickStart(_nextFineTick)
        : a.loopFrames;
    return math.min(nextS, nextF);
  }

  void _onLoopEnd(_Arrangement a) {
    if (looping) {
      _rewind(a);
      return;
    }
    _playing = false;
    _finishing = true;
  }

  void _rewind(_Arrangement a) {
    _position = 0;
    _nextStep = 0;
    _nextFineTick = 0;
    _lastLoopFrames = a.loopFrames;
    _lastSteps = a.steps;
  }

  void _clearSound() {
    _mixer.clear();
    _echo.reset();
    _beats.reset();
  }

  void _mix(Float32List out, int offset, int count) {
    _mixer.render(out, offset, count);
    _echo.process(out, offset, count);
    _beats.render(out, offset, count);
  }

  void _triggerStep(_Arrangement a, int step) {
    final triggers = a.byStep[step];
    if (triggers.isEmpty) return;
    final vel = (1.0 / math.sqrt(triggers.length)) * _noteVelocity;
    for (final t in triggers) {
      _mixer.add(
        Voice(
          instrument: t.instrument,
          frequency: t.frequency,
          holdFrames: t.lengthSteps * a.stepFrames,
          velocity: vel,
          sampleRate: sampleRate,
        ),
      );
    }
  }

  _Arrangement _arrange(Project project) {
    final steps = math.max(project.steps, 1);
    final loopFrames = math.max(
      (loopSeconds(project.bpm, steps) * sampleRate).toInt(),
      steps * 2,
    );
    final byStep = List<List<_Trigger>>.generate(steps, (_) => <_Trigger>[]);
    for (final note in project.notes()) {
      if (note.step >= 0 && note.step < steps) {
        final midi =
            project.scale.midiForRow(note.row, project.rows, project.rootMidi);
        byStep[note.step].add(
          _Trigger(note.instrument, midiToHz(midi), note.length),
        );
      }
    }
    final beats = BeatSchedule.build(
      beats: project.beats,
      rootMidi: project.rootMidi,
      scale: project.scale,
      steps: steps,
    );
    return _Arrangement(
      steps: steps,
      loopFrames: loopFrames,
      byStep: byStep,
      beats: beats,
    );
  }
}

class OfflineRenderer {
  const OfflineRenderer._();

  static const int sampleRate = 44100;
  static const int _blockFrames = 1024;
  static const int _maxTailSeconds = 8;
  static const double _audibleThreshold = 5.0e-4;
  static const double _keepAfterLastSeconds = 0.15;
  static const double _masterGain = 0.5;

  static Float32List render(Project project, {int rate = sampleRate}) {
    final seq = Sequencer(sampleRate: rate, looping: false);
    seq.setProject(project);
    seq.start();

    final loopFrames = seq.loopFrames;
    final maxFrames = loopFrames + (rate * _maxTailSeconds);
    final out = Float32List(maxFrames);
    final block = Float32List(_blockFrames);

    int rendered = 0;
    while (rendered < loopFrames ||
        (seq.isTailSounding && rendered < maxFrames)) {
      final chunk = math.min(_blockFrames, maxFrames - rendered);
      seq.render(block, chunk);
      for (int i = 0; i < chunk; i++) {
        out[rendered + i] = Sequencer.softClip(block[i] * _masterGain);
      }
      rendered += chunk;
    }

    final trimmed = _trimmedLength(out, rendered, loopFrames, rate);
    return Float32List.sublistView(out, 0, trimmed);
  }

  static int _trimmedLength(
    Float32List samples,
    int rendered,
    int loopFrames,
    int rate,
  ) {
    int lastAudible = loopFrames - 1;
    for (int i = rendered - 1; i >= loopFrames; i--) {
      if (samples[i].abs() >= _audibleThreshold) {
        lastAudible = i;
        break;
      }
    }
    if (lastAudible < loopFrames) {
      return math.min(loopFrames, rendered);
    }
    return math.min(rendered, lastAudible + 1 + (rate * _keepAfterLastSeconds).toInt());
  }
}
