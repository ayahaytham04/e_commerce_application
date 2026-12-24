import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFF0E0E13);
  static const surface = Color(0xFF191922);
  static const surfaceElevated = Color(0xFF23232F);
  static const purple = Color(0xFF7C3AED);
  static const purpleLight = Color(0xFFA78BFA);
  static const starAmber = Color(0xFFF59E0B);
  static const inStockGreen = Color(0xFF22C55E);
  static const outOfStockRed = Color(0xFFEF4444);
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFF9CA3AF);
  static const divider = Color(0xFF2A2A37);
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.purple,
      surface: AppColors.surface,
    ),
    useMaterial3: true,
  );
}
