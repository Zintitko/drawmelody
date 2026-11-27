import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_pcm_sound/flutter_pcm_sound.dart';

import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';
import 'sequencer.dart';

/// Drives real-time low-latency PCM audio synthesis via [FlutterPcmSound].
class LiveAudioEngine {
  LiveAudioEngine({this.sampleRate = 44100})
      : sequencer = Sequencer(sampleRate: sampleRate, looping: true),
        _renderBuffer = Float32List(_chunkFrames);

  static const int _chunkFrames = 1024;
  static const int _feedThreshold = 2048;
  static const double _masterGain = 0.5;

  final int sampleRate;
  final Sequencer sequencer;
  final Float32List _renderBuffer;

  bool _initialized = false;
  bool _streaming = false;
  bool _disposed = false;
  bool _pcmSupported = true;
  int _previewIdleFrames = 0;

  bool get isPlaying => sequencer.isPlaying;
  double get progress => sequencer.progress;

  Future<void> init() async {
    if (_initialized || _disposed || kIsWeb) return;
    try {
      await FlutterPcmSound.setLogLevel(LogLevel.none);
      await FlutterPcmSound.setup(
        sampleRate: sampleRate,
        channelCount: 1,
        iosAudioCategory: IosAudioCategory.playback,
      );
      await FlutterPcmSound.setFeedThreshold(_feedThreshold);
      FlutterPcmSound.setFeedCallback(_onFeed);
      _initialized = true;
    } catch (_) {
      _pcmSupported = false;
    }
  }

  void setProject(Project project) {
    sequencer.setProject(project);
  }

  Future<void> start() async {
    if (!_initialized) await init();
    sequencer.start();
    _streaming = true;
    if (_pcmSupported) {
      // Prime 2 chunks immediately so playback begins smoothly.
      _feedOnce();
      _feedOnce();
      FlutterPcmSound.start();
    }
  }

  void stop() {
    sequencer.stop();
    _streaming = false;
  }

  Future<void> previewNote(Instrument instrument, int midiNote) async {
    if (!_initialized) await init();
    sequencer.triggerPreview(instrument, midiNote);
    _previewIdleFrames = sampleRate; // Keep feeding ~1s for decay tail.
    if (!_streaming && _pcmSupported) {
      _streaming = true;
      _feedOnce();
      FlutterPcmSound.start();
    }
  }

  void _onFeed(int remainingFrames) {
    if (_disposed || !_streaming) return;
    if (!sequencer.isPlaying) {
      if (_previewIdleFrames <= 0) {
        _streaming = false;
        return;
      }
      _previewIdleFrames -= _chunkFrames;
    }
    _feedOnce();
  }

  void _feedOnce() {
    if (_disposed || !_pcmSupported) return;
    sequencer.render(_renderBuffer, _chunkFrames);
    final bytes = ByteData(_chunkFrames * 2);
    for (int i = 0; i < _chunkFrames; i++) {
      final clipped = Sequencer.softClip(_renderBuffer[i] * _masterGain);
      final pcm = (clipped.clamp(-1.0, 1.0) * 32767.0).toInt();
      bytes.setInt16(i * 2, pcm, Endian.host);
    }
    unawaited(FlutterPcmSound.feed(PcmArrayInt16(bytes: bytes)));
  }

  Future<void> dispose() async {
    _disposed = true;
    _streaming = false;
    sequencer.stop();
    if (_initialized) {
      FlutterPcmSound.setFeedCallback(null);
      try {
        await FlutterPcmSound.release();
      } catch (_) {}
      _initialized = false;
    }
  }
}
