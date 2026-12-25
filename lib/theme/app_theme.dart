import 'package:flutter/material.dart';

class AppColors {
  // Light Mode Palette (sesuai desain Figma)
  static const lightBg = Color(0xFFE3F3F5);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightBorder = Color(0xFFCBD5E1);
  static const lightPrimary = Color(0xFF166534);
  static const lightPrimarySoft = Color(0xFFDCFCE7);
  static const lightText = Color(0xFF0F172A);
  static const lightSubtext = Color(0xFF64748B);

  // Dark Mode Palette (sesuai desain Figma)
  static const darkBg = Color(0xFF0B132B);
  static const darkSurface = Color(0xFF1C2541);
  static const darkBorder = Color(0xFF3A506B);
  static const darkPrimary = Color(0xFF5BC0BE);
  static const darkText = Color(0xFFFFFFFF);
  static const darkSubtext = Color(0xFFA8B8D0);

  // Status Colors
  static const danger = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const success = Color(0xFF22C55E);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.lightBg,
    primaryColor: AppColors.lightPrimary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.lightPrimary,
      surface: AppColors.lightSurface,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.darkBg,
    primaryColor: AppColors.darkPrimary,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.darkPrimary,
      surface: AppColors.darkSurface,
    ),
  );
}