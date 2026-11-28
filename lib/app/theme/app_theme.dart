import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:mehngai_tracker/app/theme/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.green,
        primary: AppColors.green,
        secondary: AppColors.amber,
        surface: AppColors.white,
      ),
      scaffoldBackgroundColor: AppColors.ground,
    );
    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.ink,
        displayColor: AppColors.ink,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.ground,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
    );
  }
}

/// Numbers aur headings ke liye Space Grotesk, baqi text ke liye Inter.
abstract final class AppText {
  static TextStyle heading({
    double size = 20,
    FontWeight weight = FontWeight.w700,
    Color color = AppColors.ink,
  }) =>
      GoogleFonts.spaceGrotesk(fontSize: size, fontWeight: weight, color: color);

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = AppColors.ink,
  }) =>
      GoogleFonts.inter(fontSize: size, fontWeight: weight, color: color);
}
