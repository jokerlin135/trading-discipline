import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const background = Color(0xFF0B1323);
  static const surface = Color(0xFF16213E);
  static const surfaceElevated = Color(0xFF1C2C51);
  static const accent = Color(0xFFE94560);
  static const accentSoft = Color(0xFFF2A7B4);
  static const success = Color(0xFF42D392);
  static const warning = Color(0xFFFFC857);
  static const textPrimary = Color(0xFFF5F7FA);
  static const textMuted = Color(0xFF9AA5BE);
  static const stroke = Color(0xFF253557);
}

class AppTheme {
  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    final useRuntimeFonts = GoogleFonts.config.allowRuntimeFetching;
    final bodyText =
        useRuntimeFonts
            ? GoogleFonts.dmSansTextTheme(base.textTheme)
            : base.textTheme;
    final displayFont =
        useRuntimeFonts
            ? GoogleFonts.spaceGroteskTextTheme(bodyText)
            : bodyText;

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      textTheme: displayFont.copyWith(
        bodyLarge: bodyText.bodyLarge?.copyWith(color: AppColors.textPrimary),
        bodyMedium: bodyText.bodyMedium?.copyWith(color: AppColors.textPrimary),
        bodySmall: bodyText.bodySmall?.copyWith(color: AppColors.textMuted),
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.warning,
        surface: AppColors.surface,
        onPrimary: Colors.white,
        onSecondary: AppColors.background,
        onSurface: AppColors.textPrimary,
        error: AppColors.accent,
      ),
      cardColor: AppColors.surface,
      dividerColor: AppColors.stroke,
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.background.withValues(alpha: 0.96),
        indicatorColor: AppColors.accent.withValues(alpha: 0.18),
        labelTextStyle: WidgetStatePropertyAll(
          bodyText.labelMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final color =
              states.contains(WidgetState.selected)
                  ? AppColors.accent
                  : AppColors.textMuted;
          return IconThemeData(color: color);
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.stroke),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: AppColors.accent, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: bodyText.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: AppColors.surfaceElevated,
        selectedColor: AppColors.accent.withValues(alpha: 0.22),
        side: const BorderSide(color: AppColors.stroke),
        labelStyle: bodyText.bodyMedium?.copyWith(color: AppColors.textPrimary),
      ),
    );
  }
}
