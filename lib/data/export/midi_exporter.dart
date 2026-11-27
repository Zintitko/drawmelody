import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';
import '../audio/beat_engine.dart';
import '../audio/sequencer.dart';

class _MidiEvent {
  const _MidiEvent(this.tick, this.status, this.data1, this.data2);
  final int tick;
  final int status;
  final int data1;
  final int data2;
}

class _BeatHit {
  const _BeatHit(this.channel, this.note, this.seconds, this.velocity);
  final int channel;
  final int note;
  final double seconds;
  final int velocity;
}

class MidiExporter {
  const MidiExporter._();

  static const int ppq = 480;
  static const int ticksPerStep = 160;
  static const int _eighthHatTicks = 240;
  static const int _noteOn = 0x90;
  static const int _noteOff = 0x80;
  static const int _programChange = 0xC0;
  static const int _drumChannel = 9;
  static const int _bassChannel = 14;
  static const int _arpChannel = 15;
  static const int _bassProgram = 38;
  static const int _arpProgram = 10;

  static const _kick = _BeatHit(_drumChannel, 36, 0.09, 110);
  static const _snare = _BeatHit(_drumChannel, 38, 0.045, 100);
  static const _clap = _BeatHit(_drumChannel, 39, 0.065, 95);
  static const _tom = _BeatHit(_drumChannel, 45, 0.13, 100);
  static const _hiHat = _BeatHit(_drumChannel, 42, 0.012, 85);
  static const _openHat = _BeatHit(_drumChannel, 46, 0.16, 85);

  static Future<File> export(Project project, File out) async {
    final bytes = encode(project);
    await out.parent.create(recursive: true);
    await out.writeAsBytes(bytes, flush: true);
    return out;
  }

  static Uint8List encode(Project project) {
    final bpm = Sequencer.safeBpm(project.bpm);
    final track = BytesBuilder();

    // Tempo meta event
    final microsPerBeat = (60000000.0 / bpm).toInt();
    _writeVarLen(track, 0);
    track.add([
      0xFF,
      0x51,
      0x03,
      (microsPerBeat >> 16) & 0xFF,
      (microsPerBeat >> 8) & 0xFF,
      microsPerBeat & 0xFF,
    ]);

    // Map used instruments to melodic channels (0..8, 10..13)
    final notes = project.notes();
    final instChannel = <Instrument, int>{};
    int nextCh = 0;
    for (final n in notes) {
      if (!instChannel.containsKey(n.instrument)) {
        if (nextCh == _drumChannel) nextCh++;
        final ch = nextCh <= 13 ? nextCh++ : 13;
        instChannel[n.instrument] = ch;
        _writeVarLen(track, 0);
        track.add([_programChange | ch, n.instrument.midiProgram & 0x7F]);
      }
    }

    if (project.beats.bass) {
      _writeVarLen(track, 0);
      track.add([_programChange | _bassChannel, _bassProgram]);
    }
    if (project.beats.arpeggio) {
      _writeVarLen(track, 0);
      track.add([_programChange | _arpChannel, _arpProgram]);
    }

    final events = <_MidiEvent>[];
    final endTick = project.steps * ticksPerStep;

    for (final note in notes) {
      final ch = instChannel[note.instrument] ?? 0;
      final midi = project.scale
          .midiForRow(note.row, project.rows, project.rootMidi)
          .clamp(0, 127);
      final start = note.step * ticksPerStep;
      final stop = math.min((note.step + note.length) * ticksPerStep, endTick);
      events.add(_MidiEvent(start, _noteOn | ch, midi, 100));
      events.add(_MidiEvent(stop, _noteOff | ch, midi, 0));
    }

    // Backing beats
    for (int step = 0; step < project.steps; step++) {
      final tick = step * ticksPerStep;
      for (final sound in BeatPattern.soundsAtStep(project.beats, step)) {
        final hit = switch (sound) {
          BeatSound.bass =>
            _BeatHit(_bassChannel, project.rootMidi, 0.24, 100),
          BeatSound.arpeggio => _BeatHit(
              _arpChannel,
              BeatPattern.arpeggioMidi(project.scale, project.rootMidi, step),
              0.09,
              75,
            ),
          BeatSound.kick => _kick,
          BeatSound.snare => _snare,
          BeatSound.clap => _clap,
          BeatSound.tom => _tom,
          BeatSound.hiHat => _hiHat,
          BeatSound.openHat => _openHat,
        };
        _addHit(events, hit, tick, endTick, bpm);
      }
    }

    if (project.beats.hiHat && project.beats.hiHatEighths) {
      for (int t = 0; t < endTick; t += _eighthHatTicks) {
        _addHit(events, _hiHat, t, endTick, bpm);
      }
    }

    // Sort by tick, then note-off before note-on at identical ticks.
    events.sort((a, b) {
      final cmp = a.tick.compareTo(b.tick);
      if (cmp != 0) return cmp;
      return (a.status & 0xF0).compareTo(b.status & 0xF0);
    });

    int lastTick = 0;
    for (final e in events) {
      _writeVarLen(track, e.tick - lastTick);
      track.add([e.status, e.data1, e.data2]);
      lastTick = e.tick;
    }

    // End of track
    _writeVarLen(track, math.max(0, endTick - lastTick));
    track.add([0xFF, 0x2F, 0x00]);

    final trackBytes = track.toBytes();
    final out = BytesBuilder();
    // MThd
    out.add('MThd'.codeUnits);
    out.add(_int32(6));
    out.add(_int16(0)); // format 0
    out.add(_int16(1)); // 1 track
    out.add(_int16(ppq));
    // MTrk
    out.add('MTrk'.codeUnits);
    out.add(_int32(trackBytes.length));
    out.add(trackBytes);
    return out.toBytes();
  }

  static void _addHit(
    List<_MidiEvent> events,
    _BeatHit hit,
    int tick,
    int endTick,
    double bpm,
  ) {
    final dur = math.max(((hit.seconds * bpm) / 60.0 * ppq).toInt(), 1);
    final offTick = math.min(tick + dur, math.min(tick + ticksPerStep, endTick));
    final note = hit.note.clamp(0, 127);
    events.add(_MidiEvent(tick, _noteOn | hit.channel, note, hit.velocity));
    events.add(_MidiEvent(offTick, _noteOff | hit.channel, note, 0));
  }

  static void _writeVarLen(BytesBuilder out, int value) {
    int v = value < 0 ? 0 : value;
    int buffer = v & 0x7F;
    while ((v >>= 7) > 0) {
      buffer = (buffer << 8) | 0x80 | (v & 0x7F);
    }
    while (true) {
      out.addByte(buffer & 0xFF);
      if ((buffer & 0x80) == 0) break;
      buffer >>>= 8;
    }
  }

  static List<int> _int32(int v) => [
        (v >> 24) & 0xFF,
        (v >> 16) & 0xFF,
        (v >> 8) & 0xFF,
        v & 0xFF,
      ];

  static List<int> _int16(int v) => [(v >> 8) & 0xFF, v & 0xFF];
}
