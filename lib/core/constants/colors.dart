import 'package:flutter/material.dart';

/// Color constants for HealthConnect app
/// Designed to be color-blind friendly and accessible
/// Healthcare-friendly muted teal/blue-green palette
class AppColors {
  // Primary color - Muted Teal/Blue-Green (Healthcare)
  static const Color primary = Color(0xFF4A9BA8);
  static const Color primaryDark = Color(0xFF2F5D62);
  static const Color primaryLight = Color(0xFF7CB8D0);
  
  // Background colors
  static const Color background = Color(0xFFF8FAFB);
  static const Color surface = Color(0xFFFFFFFF);
  
  // Accent colors
  static const Color accent = Color(0xFF5F7D7E);
  static const Color accentLight = Color(0xFFA9D6E5);
  static const Color accentSoft = Color(0xFFE8F4F8);
  
  // Text colors
  static const Color textPrimary = Color(0xFF1F2D3D);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);
  
  // Status colors
  static const Color error = Color(0xFFC94C4C);
  static const Color success = Color(0xFF4A9BA8);
  static const Color warning = Color(0xFF8B6F47);
  
  // Border and divider
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFE5E5E5);
  
  // Disabled state
  static const Color disabled = Color(0xFFCCCCCC);
  
  // Input field background (soft pastel)
  static const Color inputBackground = Color(0xFFE8F4F8);
  
  // Private constructor to prevent instantiation
  AppColors._();
}
