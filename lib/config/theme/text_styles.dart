import 'package:flutter/material.dart';

class AppTextStyles {
  static const TextTheme textTheme = TextTheme(
    headlineMedium: TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 28,
      letterSpacing: 1.1,
    ),
    bodyMedium: TextStyle(
      fontSize: 17,
      color: Color(0xFF101828),
    ),
    labelLarge: TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: 18,
    ),
    titleSmall: TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 16,
    ),
  );
}
