import 'dart:io';
import 'dart:typed_data';

import '../../domain/models/project.dart';
import '../audio/sequencer.dart';

class WavExporter {
  const WavExporter._();

  static const int headerBytes = 44;

  static Future<File> export(Project project, File out) async {
    final samples = OfflineRenderer.render(project);
    final bytes = encode(samples, OfflineRenderer.sampleRate);
    await out.parent.create(recursive: true);
    await out.writeAsBytes(bytes, flush: true);
    return out;
  }

  static Uint8List encode(Float32List samples, int sampleRate) {
    final dataLength = samples.length * 2;
    final buffer = Uint8List(headerBytes + dataLength);
    final bd = ByteData.sublistView(buffer);

    // RIFF header
    buffer.setRange(0, 4, 'RIFF'.codeUnits);
    bd.setUint32(4, dataLength + 36, Endian.little);
    buffer.setRange(8, 12, 'WAVE'.codeUnits);

    // fmt chunk
    buffer.setRange(12, 16, 'fmt '.codeUnits);
    bd.setUint32(16, 16, Endian.little); // PCM fmt chunk size
    bd.setUint16(20, 1, Endian.little); // PCM format
    bd.setUint16(22, 1, Endian.little); // mono
    bd.setUint32(24, sampleRate, Endian.little);
    bd.setUint32(28, sampleRate * 2, Endian.little); // byte rate
    bd.setUint16(32, 2, Endian.little); // block align
    bd.setUint16(34, 16, Endian.little); // bits per sample

    // data chunk
    buffer.setRange(36, 40, 'data'.codeUnits);
    bd.setUint32(40, dataLength, Endian.little);

    int offset = headerBytes;
    for (int i = 0; i < samples.length; i++) {
      final pcm = (samples[i].clamp(-1.0, 1.0) * 32767.0).toInt();
      bd.setInt16(offset, pcm, Endian.little);
      offset += 2;
    }
    return buffer;
  }
}
