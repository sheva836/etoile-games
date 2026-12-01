import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFF0F1115);
  static const surface = Color(0xFF171A20);
  static const line = Color(0xFF2A2E36);
  static const cream = Color(0xFFEDE6D8);
  static const muted = Color(0xFF8D8A84);
  static const accent = Color(0xFFC8452D); // satu-satunya warna aksen
}

class AppText {
  // Serif hanya untuk judul besar, nama toko, dan harga.
  static TextStyle serif({
    double size = 16,
    FontWeight weight = FontWeight.w600,
    Color color = AppColors.cream,
    FontStyle style = FontStyle.normal,
    double spacing = 0,
    double? height,
  }) =>
      GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: weight,
        color: color,
        fontStyle: style,
        letterSpacing: spacing,
        height: height,
      );

  static TextStyle sans({
    double size = 13,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.cream,
    double spacing = 0,
  }) =>
      TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: spacing,
      );
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        surface: AppColors.background,
      ),
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.cream,
        displayColor: AppColors.cream,
      ),
    );
  }
}
