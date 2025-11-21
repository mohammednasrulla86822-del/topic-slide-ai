import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF6C63FF);
  static const Color accent  = Color(0xFF00D4FF);

  // Light Theme
  static const Color background = Color(0xFFF8FAFC);
  static const Color card = Colors.white;
  static const Color surface = Colors.white; // Added for light theme surface
  static const Color textDark = Color(0xFF1E293B);
  static const Color textHint = Color(0xFF94A3B8);
  static const Color textPrimary = Color(
      0xFF161B22); // Added for signup/login screens
  static const Color textSecondary = Color(0xFF6B7280); // Added for muted gray
  static const Color divider = Color(0xFFE5E7EB); // Light gray for dividers

  // Social Brand Colors
  static const Color google = Color(0xFFDB4437);
  static const Color facebook = Color(0xFF1877F3);
  static const Color twitter = Color(0xFF1DA1F2);

  // Dark Theme
  static const Color backgroundDark = Color(0xFF0D0D0D);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color cardDark = Color(
      0xFF23232D); // not always used, but clear name
  static const Color borderDark = Color(0xFF333333);
  static const Color textLight = Color(0xFFE4E4E7);
  static const Color textLightSecondary = Color(0xFFA0A0AB);

  // General
  static const Color white = Colors.white;
}
