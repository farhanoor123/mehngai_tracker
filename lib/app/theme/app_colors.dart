import 'package:flutter/material.dart';

/// Design ke saare rang ek jagah (Mehngai Tracker design tokens).
abstract final class AppColors {
  static const Color green = Color(0xFF0B6B4F);
  static const Color deepGreen = Color(0xFF0A3D2E);
  static const Color chipDark = Color(0xFF14533F);
  static const Color amber = Color(0xFFF4A62A);
  static const Color softGreen = Color(0xFFDDEFE6);
  static const Color paleGreen = Color(0xFFEEF6F1);
  static const Color mint = Color(0xFFBFE0D2);

  static const Color upBg = Color(0xFFFBE6DA);
  static const Color upText = Color(0xFF8A2F05);
  static const Color upStrong = Color(0xFFB8410A);
  static const Color downText = Color(0xFF0A5A42);

  static const Color ground = Color(0xFFF6F4EE);
  static const Color border = Color(0xFFE6E2D6);
  static const Color divider = Color(0xFFEEF0EC);
  static const Color ink = Color(0xFF12201B);
  static const Color muted = Color(0xFF5A6560);
  static const Color white = Color(0xFFFFFFFF);

  /// Item ki category/tone ke hisaab se tile ke rang: (background, text).
  static (Color, Color) tone(String name) {
    switch (name) {
      case 'amber':
        return (const Color(0xFFFDEFD2), const Color(0xFF5C3A00));
      case 'mint':
        return (const Color(0xFFDDEFE6), const Color(0xFF0A3D2E));
      case 'rose':
        return (const Color(0xFFFBE6DA), const Color(0xFF7A2A04));
      case 'lime':
        return (const Color(0xFFEAF3D7), const Color(0xFF2D4A0B));
      case 'pink':
        return (const Color(0xFFF3E3EC), const Color(0xFF5A1B3E));
      case 'blue':
        return (const Color(0xFFE6EEF9), const Color(0xFF1D3F73));
      default:
        return (const Color(0xFFEEF0EC), const Color(0xFF12201B));
    }
  }
}
