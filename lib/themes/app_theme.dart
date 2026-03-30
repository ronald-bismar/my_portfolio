import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: 'Rubik',
    colorScheme: const ColorScheme.dark(
      primary:    AppColors.secondary,
      secondary:  AppColors.bluelight,
      surface:    AppColors.darkSurface,
      onPrimary:  AppColors.darkText,
      onSurface:  AppColors.darkText,
    ),
    textTheme: const TextTheme(
      bodyLarge:  TextStyle(fontSize: 18, fontWeight: FontWeight.bold,   color: AppColors.darkText),
      bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.darkText),
      bodySmall:  TextStyle(fontSize: 14, fontWeight: FontWeight.w300,   color: AppColors.gray),
    ),
  );

  static ThemeData get light => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    fontFamily: 'Rubik',
    colorScheme: const ColorScheme.light(
      primary:    AppColors.secondary,
      secondary:  AppColors.bluelight,
      surface:    AppColors.lightSurface,
      onPrimary:  AppColors.darkText,
      onSurface:  AppColors.lightText,
    ),
    textTheme: const TextTheme(
      bodyLarge:  TextStyle(fontSize: 18, fontWeight: FontWeight.bold,   color: AppColors.lightText),
      bodyMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.lightText),
      bodySmall:  TextStyle(fontSize: 14, fontWeight: FontWeight.w300,   color: AppColors.gray),
    ),
  );
}