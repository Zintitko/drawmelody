enum BrushSize {
  extraSmall('EXTRA_SMALL', 'Extra small', 0.4),
  small('SMALL', 'Small', 0.6),
  medium('MEDIUM', 'Medium', 1.0),
  large('LARGE', 'Large', 1.6),
  extraLarge('EXTRA_LARGE', 'Extra large', 2.0),
  huge('HUGE', 'Huge', 2.4);

  const BrushSize(this.jsonName, this.label, this.scale);

  final String jsonName;
  final String label;
  final double scale;

  static BrushSize parse(String? name) {
    if (name == null) return BrushSize.medium;
    for (final s in BrushSize.values) {
      if (s.jsonName == name || s.name == name) return s;
    }
    return BrushSize.medium;
  }
}

enum BrushType {
  pen(
    'PEN',
    'Pen',
    6.0,
    'assets/images/brushes/img_dm_brush_pen.png',
  ),
  pencil(
    'PENCIL',
    'Pencil',
    4.0,
    'assets/images/brushes/img_dm_brush_pencil.png',
  ),
  marker(
    'MARKER',
    'Marker',
    16.0,
    'assets/images/brushes/img_dm_brush_marker.png',
  ),
  spray(
    'SPRAY',
    'Spray',
    26.0,
    'assets/images/brushes/img_dm_brush_spray.png',
  ),
  dotted(
    'DOTTED',
    'Dotted',
    10.0,
    'assets/images/brushes/img_dm_brush_flat.png',
  ),
  paintbrush(
    'PAINTBRUSH',
    'Paintbrush',
    18.0,
    'assets/images/brushes/img_dm_brush_round.png',
  );

  const BrushType(this.jsonName, this.label, this.baseWidthPx, this.iconAsset);

  final String jsonName;
  final String label;
  final double baseWidthPx;
  final String iconAsset;

  double widthPx(BrushSize size) => baseWidthPx * size.scale;

  static BrushType parse(String? name) {
    if (name == null) return BrushType.pen;
    for (final b in BrushType.values) {
      if (b.jsonName == name || b.name == name) return b;
    }
    return BrushType.pen;
  }
}

enum Tool {
  brush('BRUSH'),
  eraser('ERASER');

  const Tool(this.jsonName);
  final String jsonName;

  static Tool parse(String? name) {
    if (name == 'ERASER' || name == 'eraser') return Tool.eraser;
    return Tool.brush;
  }
}
