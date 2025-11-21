import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/text_styles.dart';

class AppTheme {
  // --------------------------
  // LIGHT THEME
  // --------------------------
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.background,
    textTheme: AppTextStyles.textTheme,
    fontFamily: 'Inter',

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.white,
      foregroundColor: AppColors.primary,
      titleTextStyle: AppTextStyles.textTheme.headlineMedium,
    ),

    colorScheme: ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.card,
    ),
  );

  // --------------------------
  // DARK THEME
  // --------------------------
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.surfaceDark,
    textTheme: AppTextStyles.textTheme.apply(
      bodyColor: Colors.white,
      displayColor: Colors.white,
    ),
    fontFamily: 'Inter',

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.surfaceDark,
      foregroundColor: Colors.white,
      titleTextStyle: AppTextStyles.textTheme.headlineMedium!.copyWith(
        color: Colors.white,
      ),
    ),

    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.surfaceDark,
    ),
  );
}
