import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color background = Color(0xFF0B0E14);
  static const Color surface = Color(0xFF151B26);
  static const Color portalGreen = Color(0xFF39FF14);
  static const Color portalGlow = Color(0xFF00E676);
  static const Color dangerRed = Color(0xFFFF3B30);
  static const Color textPrimary = Color(0xFFF0F6FC);
  static const Color textSecondary = Color(0xFF8B949E);

  /// Цвет по статусу персонажа (используется в карточке и в досье)
  static Color statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'alive':
        return portalGreen;
      case 'dead':
        return dangerRed;
      default:
        return Colors.amber;
    }
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: portalGreen,
      colorScheme: const ColorScheme.dark(
        primary: portalGreen,
        secondary: portalGlow,
        surface: surface,
        error: dangerRed,
      ),
      textTheme: GoogleFonts.shareTechMonoTextTheme(
        ThemeData.dark().textTheme,
      ).apply(
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
      ),
    );
  }
}
