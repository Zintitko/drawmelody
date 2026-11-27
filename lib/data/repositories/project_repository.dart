import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../domain/models/instrument.dart';
import '../../domain/models/project.dart';
import '../export/midi_exporter.dart';
import '../export/wav_exporter.dart';
import '../services/project_json.dart';

enum ExportKind { wav, midi, mp4 }

class ExportRecord {
  const ExportRecord({
    required this.file,
    required this.name,
    required this.kind,
    required this.updatedAt,
    required this.sizeBytes,
  });

  final File file;
  final String name;
  final ExportKind kind;
  final int updatedAt;
  final int sizeBytes;
}

class ProjectRepository {
  ProjectRepository();

  static const _uuid = Uuid();

  Future<Directory> _baseDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory('${docs.path}/draw_melody');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<Directory> _draftsDir() async {
    final base = await _baseDir();
    final dir = Directory('${base.path}/projects');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<Directory> _exportsDir() async {
    final base = await _baseDir();
    final dir = Directory('${base.path}/exports');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<Directory> _backgroundsDir() async {
    final base = await _baseDir();
    final dir = Directory('${base.path}/backgrounds');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Project createNewProject({
    Instrument instrument = Instrument.softKey,
    bool pixelMode = false,
    String? title,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = _uuid.v4();
    return Project(
      id: id,
      title: title ?? 'Melody ${DateTime.now().hour.toString().padLeft(2, '0')}:${DateTime.now().minute.toString().padLeft(2, '0')}',
      createdAt: now,
      updatedAt: now,
      showFilledCells: pixelMode,
      selectedInstrument: instrument,
    );
  }

  Project cloneFromTemplate(Project template) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return template.copyWith(
      id: _uuid.v4(),
      createdAt: now,
      updatedAt: now,
    );
  }

  Future<Project> saveDraft(Project project) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final toSave = project.copyWith(
      id: project.id.isEmpty ? _uuid.v4() : project.id,
      createdAt: project.createdAt == 0 ? now : project.createdAt,
      updatedAt: now,
    );
    final dir = await _draftsDir();
    final file = File('${dir.path}/${toSave.id}.json');
    await file.writeAsString(ProjectJson.toJson(toSave), flush: true);
    return toSave;
  }

  Future<List<Project>> loadDrafts() async {
    final dir = await _draftsDir();
    final entries = await dir.list().toList();
    final projects = <Project>[];
    for (final entity in entries) {
      if (entity is File && entity.path.endsWith('.json')) {
        try {
          final content = await entity.readAsString();
          final fallbackId = entity.uri.pathSegments.last.replaceAll('.json', '');
          projects.add(ProjectJson.parse(content, fallbackId: fallbackId));
        } catch (_) {
          // Skip corrupted draft
        }
      }
    }
    projects.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return projects;
  }

  Future<void> deleteDraft(String id) async {
    final dir = await _draftsDir();
    final file = File('${dir.path}/$id.json');
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<ExportRecord> exportWav(Project project) async {
    final dir = await _exportsDir();
    final slug = _safeFileName(project.title.isEmpty ? 'melody' : project.title);
    final ts = DateTime.now().millisecondsSinceEpoch;
    final out = File('${dir.path}/${slug}_$ts.wav');
    await WavExporter.export(project, out);
    final stat = await out.stat();
    return ExportRecord(
      file: out,
      name: out.uri.pathSegments.last,
      kind: ExportKind.wav,
      updatedAt: stat.modified.millisecondsSinceEpoch,
      sizeBytes: stat.size,
    );
  }

  Future<ExportRecord> exportMidi(Project project) async {
    final dir = await _exportsDir();
    final slug = _safeFileName(project.title.isEmpty ? 'melody' : project.title);
    final ts = DateTime.now().millisecondsSinceEpoch;
    final out = File('${dir.path}/${slug}_$ts.mid');
    await MidiExporter.export(project, out);
    final stat = await out.stat();
    return ExportRecord(
      file: out,
      name: out.uri.pathSegments.last,
      kind: ExportKind.midi,
      updatedAt: stat.modified.millisecondsSinceEpoch,
      sizeBytes: stat.size,
    );
  }

  Future<List<ExportRecord>> loadExports() async {
    final dir = await _exportsDir();
    final entries = await dir.list().toList();
    final records = <ExportRecord>[];
    for (final entity in entries) {
      if (entity is! File) continue;
      final name = entity.uri.pathSegments.last;
      final lower = name.toLowerCase();
      ExportKind? kind;
      if (lower.endsWith('.wav')) {
        kind = ExportKind.wav;
      } else if (lower.endsWith('.mid') || lower.endsWith('.midi')) {
        kind = ExportKind.midi;
      } else if (lower.endsWith('.mp4')) {
        kind = ExportKind.mp4;
      }
      if (kind == null) continue;
      final stat = await entity.stat();
      records.add(
        ExportRecord(
          file: entity,
          name: name,
          kind: kind,
          updatedAt: stat.modified.millisecondsSinceEpoch,
          sizeBytes: stat.size,
        ),
      );
    }
    records.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return records;
  }

  Future<void> deleteExport(File file) async {
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<String> importLocalBackground(File source) async {
    final dir = await _backgroundsDir();
    final name = '${_uuid.v4()}.png';
    final dest = File('${dir.path}/$name');
    await source.copy(dest.path);
    return dest.path;
  }

  String _safeFileName(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[^a-zA-Z0-9_-]+'), '_');
    return cleaned.isEmpty ? 'melody' : cleaned;
  }
}
