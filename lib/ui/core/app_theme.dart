import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const Color bg = Color(0xFFFFFEF8);
  static const Color drawBg = Color(0xFFF7F3ED);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF6F8F5);
  static const Color primary = Color(0xFF01C8B3);
  static const Color primarySoft = Color(0xFFE6FAF7);
  static const Color secondary = Color(0xFF90C8C2);
  static const Color ink = Color(0xFF263A35);
  static const Color muted = Color(0xFF6B7B77);
  static const Color black = Color(0xFF222222);
  static const Color stroke = Color(0xFFE3E2E2);
  static const Color cardStroke = Color(0xFFF0ECE6);
  static const Color canvasStroke = Color(0xFFF5F0E6);
  static const Color brushTray = Color(0xFFF5F3F0);
  static const Color track = Color(0xFFF2F5F2);
  static const Color trackOff = Color(0xFFDADADA);
  static const Color playTop = Color(0xFF26F0DA);
  static const Color playBottom = Color(0xFF2EB4A6);
  static const Color templatePaper = Color(0xFFFFF9F0);
  static const Color templateBorder = Color(0xFFF7EDDF);
  static const Color paywallAccent = Color(0xFFF26A2E);
  static const Color paywallSoft = Color(0xFFFDEBDD);
  static const Color danger = Color(0xFFE03636);
}

class AppTheme {
  const AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      fontFamily: 'SVNGilroy',
      scaffoldBackgroundColor: AppColors.bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        surface: AppColors.surface,
        onSurface: AppColors.ink,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: AppColors.trackOff,
        thumbColor: Colors.white,
        overlayShape: SliderComponentShape.noOverlay,
        trackHeight: 6,
      ),
    );
  }
}
