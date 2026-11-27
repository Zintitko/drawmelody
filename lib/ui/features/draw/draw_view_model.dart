import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../../data/audio/live_audio_engine.dart';
import '../../../data/repositories/project_repository.dart';
import '../../../data/services/app_prefs.dart';
import '../../../domain/models/beats.dart';
import '../../../domain/models/brush.dart';
import '../../../domain/models/drawing_background.dart';
import '../../../domain/models/instrument.dart';
import '../../../domain/models/project.dart';
import '../../../domain/models/scale.dart';
import '../../core/canvas_renderer.dart';

class DrawViewModel extends ChangeNotifier {
  DrawViewModel({
    required Project initialProject,
    required ProjectRepository repository,
    required AppPrefs prefs,
  })  : _project = initialProject,
        _repository = repository,
        _prefs = prefs,
        _audio = LiveAudioEngine(),
        _showGrid = prefs.showGrid,
        _lineBoil = prefs.lineBoilEnabled {
    _audio.setProject(_project);
    unawaited(_audio.init());
    unawaited(_loadBackgroundImage(_project.background));
  }

  final ProjectRepository _repository;
  final AppPrefs _prefs;
  final LiveAudioEngine _audio;

  Project _project;
  final List<Stroke> _redoStack = [];
  StrokeRasterizer? _activeRasterizer;
  int _lastPreviewRow = -1;

  bool _showGrid;
  bool _lineBoil;
  bool _isDirty = false;
  bool _isExporting = false;
  ui.Image? _backgroundImage;
  String? _loadedBgKey;

  Project get project => _project;
  bool get isPlaying => _audio.isPlaying;
  double get playhead => _audio.isPlaying ? _audio.progress : -1.0;
  bool get canUndo => _project.strokes.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;
  bool get showGrid => _showGrid;
  bool get lineBoil => _lineBoil;
  bool get isDirty => _isDirty;
  bool get isExporting => _isExporting;
  ui.Image? get backgroundImage => _backgroundImage;

  List<Stroke> get visibleStrokes {
    final active = _activeRasterizer;
    if (active == null || !active.hasCells) return _project.strokes;
    return [..._project.strokes, active.toStroke()];
  }

  void togglePlay() {
    if (_audio.isPlaying) {
      _audio.stop();
    } else {
      _audio.setProject(_project);
      unawaited(_audio.start());
    }
    notifyListeners();
  }

  void stopPlayback() {
    if (_audio.isPlaying) {
      _audio.stop();
      notifyListeners();
    }
  }

  void toggleGrid() {
    _showGrid = !_showGrid;
    unawaited(_prefs.setShowGrid(_showGrid));
    notifyListeners();
  }

  void toggleLineBoil() {
    _lineBoil = !_lineBoil;
    unawaited(_prefs.setLineBoilEnabled(_lineBoil));
    notifyListeners();
  }

  void setPixelMode(bool pixelMode) {
    if (_project.showFilledCells == pixelMode) return;
    _updateProject(_project.copyWith(showFilledCells: pixelMode));
  }

  void setBpm(double bpm) {
    final clamped = bpm.roundToDouble().clamp(Project.minBpm, Project.maxBpm);
    if (_project.bpm == clamped) return;
    _updateProject(_project.copyWith(bpm: clamped));
  }

  void setRootMidi(int rootMidi) {
    final clamped = rootMidi.clamp(Project.minRootMidi, Project.maxRootMidi);
    if (_project.rootMidi == clamped) return;
    _updateProject(_project.copyWith(rootMidi: clamped));
  }

  void setScale(MusicalScale scale) {
    if (_project.scale == scale) return;
    _updateProject(_project.copyWith(scale: scale));
  }

  void setBeats(Beats beats) {
    if (_project.beats == beats) return;
    _updateProject(_project.copyWith(beats: beats));
  }

  void selectInstrument(Instrument instrument) {
    _updateProject(
      _project.copyWith(
        selectedInstrument: instrument,
        selectedTool: Tool.brush,
      ),
      markDirty: false,
    );
    if (!_audio.isPlaying) {
      final midi = _project.scale.midiForRow(
        _project.rows ~/ 2,
        _project.rows,
        _project.rootMidi,
      );
      unawaited(_audio.previewNote(instrument, midi));
    }
  }

  void selectBrush(BrushType brush) {
    _updateProject(
      _project.copyWith(
        selectedBrush: brush,
        selectedTool: Tool.brush,
      ),
      markDirty: false,
    );
  }

  void selectEraser() {
    _updateProject(
      _project.copyWith(selectedTool: Tool.eraser),
      markDirty: false,
    );
  }

  void selectBrushSize(BrushSize size) {
    _updateProject(
      _project.copyWith(selectedBrushSize: size),
      markDirty: false,
    );
  }

  Future<void> setBackground(DrawingBackground? bg) async {
    _updateProject(
      bg == null
          ? _project.copyWith(clearBackground: true)
          : _project.copyWith(background: bg),
    );
    await _loadBackgroundImage(bg);
  }

  Future<void> setLocalBackgroundFile(File file) async {
    final savedPath = await _repository.importLocalBackground(file);
    await setBackground(LocalPhotoBackground(path: savedPath, opacity: 1.0));
  }

  void setBackgroundOpacity(double opacity) {
    final bg = _project.background;
    if (bg == null) return;
    _updateProject(_project.copyWith(background: bg.withOpacity(opacity)));
  }

  void beginStroke(Offset localPos, Size canvasSize) {
    final geometry = GridGeometry(
      _project.steps,
      _project.rows,
      canvasSize.width,
      canvasSize.height,
    );
    if (geometry.isEmpty) return;

    _activeRasterizer = StrokeRasterizer(
      instrument: _project.selectedInstrument,
      tool: _project.selectedTool,
      geometry: geometry,
      cubeMode: _project.showFilledCells,
      brush: _project.selectedBrush,
      widthPx: _project.selectedBrush.widthPx(_project.selectedBrushSize),
    )..addSample(localPos.dx, localPos.dy);

    _lastPreviewRow = -1;
    _maybePreviewAt(localPos.dy, geometry);
    notifyListeners();
  }

  void updateStroke(Offset localPos, Size canvasSize) {
    final active = _activeRasterizer;
    if (active == null) return;
    active.addSample(localPos.dx, localPos.dy);
    _maybePreviewAt(localPos.dy, active.geometry);
    notifyListeners();
  }

  void endStroke() {
    final active = _activeRasterizer;
    _activeRasterizer = null;
    _lastPreviewRow = -1;
    if (active == null || !active.hasCells) {
      notifyListeners();
      return;
    }
    _redoStack.clear();
    _updateProject(
      _project.copyWith(strokes: [..._project.strokes, active.toStroke()]),
    );
  }

  void undo() {
    if (_project.strokes.isEmpty) return;
    final list = [..._project.strokes];
    final removed = list.removeLast();
    _redoStack.add(removed);
    _updateProject(_project.copyWith(strokes: list));
  }

  void redo() {
    if (_redoStack.isEmpty) return;
    final restored = _redoStack.removeLast();
    _updateProject(_project.copyWith(strokes: [..._project.strokes, restored]));
  }

  void clearDrawing() {
    if (_project.strokes.isEmpty) return;
    _redoStack.clear();
    _updateProject(_project.copyWith(strokes: const []));
  }

  Future<Project> saveDraft() async {
    final saved = await _repository.saveDraft(_project);
    _project = saved;
    _isDirty = false;
    notifyListeners();
    return saved;
  }

  Future<ExportRecord> exportWav() async {
    _isExporting = true;
    notifyListeners();
    try {
      await saveDraft();
      return await _repository.exportWav(_project);
    } finally {
      _isExporting = false;
      notifyListeners();
    }
  }

  Future<ExportRecord> exportMidi() async {
    _isExporting = true;
    notifyListeners();
    try {
      await saveDraft();
      return await _repository.exportMidi(_project);
    } finally {
      _isExporting = false;
      notifyListeners();
    }
  }

  void _maybePreviewAt(double y, GridGeometry geometry) {
    if (_audio.isPlaying || _project.selectedTool == Tool.eraser) return;
    final row = geometry.rowAt(y);
    if (row == _lastPreviewRow) return;
    _lastPreviewRow = row;
    final midi =
        _project.scale.midiForRow(row, _project.rows, _project.rootMidi);
    unawaited(_audio.previewNote(_project.selectedInstrument, midi));
  }

  void _updateProject(Project next, {bool markDirty = true}) {
    _project = next;
    if (markDirty) _isDirty = true;
    _audio.setProject(_project);
    notifyListeners();
  }

  Future<void> _loadBackgroundImage(DrawingBackground? bg) async {
    final String? key = switch (bg) {
      AssetPhotoBackground() => 'asset:${bg.flutterAssetPath}',
      LocalPhotoBackground() => 'file:${bg.path}',
      _ => null,
    };
    if (key == _loadedBgKey) return;
    _loadedBgKey = key;
    if (key == null) {
      _backgroundImage = null;
      notifyListeners();
      return;
    }
    try {
      Uint8List bytes;
      if (bg is AssetPhotoBackground) {
        final data = await rootBundle.load(bg.flutterAssetPath);
        bytes = data.buffer.asUint8List();
      } else if (bg is LocalPhotoBackground) {
        bytes = await File(bg.path).readAsBytes();
      } else {
        return;
      }
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      if (_loadedBgKey == key) {
        _backgroundImage = frame.image;
        notifyListeners();
      }
    } catch (_) {
      _backgroundImage = null;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    unawaited(_audio.dispose());
    super.dispose();
  }
}
