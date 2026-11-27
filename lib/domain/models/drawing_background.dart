import 'dart:ui';

sealed class DrawingBackground {
  const DrawingBackground({this.opacity = 1.0});

  final double opacity;

  DrawingBackground withOpacity(double opacity);

  static const String assetDir = 'background/';
  static const List<String> builtInAssetPhotos = [
    'background/bg_1.png',
    'background/bg_2.png',
    'background/bg_3.png',
    'background/bg_4.png',
    'background/bg_5.png',
    'background/bg_6.png',
    'background/bg_7.png',
    'background/bg_8.png',
    'background/bg_9.png',
    'background/bg_10.png',
    'background/bg_11.png',
    'background/bg_12.png',
    'background/bg_13.png',
    'background/bg_14.png',
    'background/bg_15.png',
  ];
}

final class SolidColorBackground extends DrawingBackground {
  const SolidColorBackground({
    required this.colorValue,
    this.custom = false,
    super.opacity = 1.0,
  });

  final int colorValue;
  final bool custom;

  Color get color => Color(colorValue);

  @override
  SolidColorBackground withOpacity(double opacity) => SolidColorBackground(
        colorValue: colorValue,
        custom: custom,
        opacity: opacity.clamp(0.0, 1.0),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SolidColorBackground &&
          colorValue == other.colorValue &&
          custom == other.custom &&
          opacity == other.opacity;

  @override
  int get hashCode => Object.hash(colorValue, custom, opacity);
}

final class GradientBackground extends DrawingBackground {
  const GradientBackground({
    required this.startColorValue,
    required this.endColorValue,
    this.radial = false,
    super.opacity = 1.0,
  });

  final int startColorValue;
  final int endColorValue;
  final bool radial;

  Color get startColor => Color(startColorValue);
  Color get endColor => Color(endColorValue);

  @override
  GradientBackground withOpacity(double opacity) => GradientBackground(
        startColorValue: startColorValue,
        endColorValue: endColorValue,
        radial: radial,
        opacity: opacity.clamp(0.0, 1.0),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GradientBackground &&
          startColorValue == other.startColorValue &&
          endColorValue == other.endColorValue &&
          radial == other.radial &&
          opacity == other.opacity;

  @override
  int get hashCode =>
      Object.hash(startColorValue, endColorValue, radial, opacity);
}

final class AssetPhotoBackground extends DrawingBackground {
  const AssetPhotoBackground({
    required this.path,
    super.opacity = 1.0,
  });

  /// Stored as `background/bg_1.png` (matching original APK JSON schema).
  final String path;

  String get flutterAssetPath =>
      path.startsWith('assets/') ? path : 'assets/$path';

  @override
  AssetPhotoBackground withOpacity(double opacity) => AssetPhotoBackground(
        path: path,
        opacity: opacity.clamp(0.0, 1.0),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssetPhotoBackground &&
          path == other.path &&
          opacity == other.opacity;

  @override
  int get hashCode => Object.hash(path, opacity);
}

final class LocalPhotoBackground extends DrawingBackground {
  const LocalPhotoBackground({
    required this.path,
    super.opacity = 1.0,
  });

  final String path;

  @override
  LocalPhotoBackground withOpacity(double opacity) => LocalPhotoBackground(
        path: path,
        opacity: opacity.clamp(0.0, 1.0),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LocalPhotoBackground &&
          path == other.path &&
          opacity == other.opacity;

  @override
  int get hashCode => Object.hash(path, opacity);
}
