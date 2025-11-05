import 'package:flutter/material.dart';

class AppColors {
  // Primary colors
  static const Color primaryGreen = Color(0xFF2D5016);
  static const Color primaryGold = Color(0xFFD4AF37);
  static const Color primaryDark = Color(0xFF1A1A1A);
  
  // Background colors
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color darkCardColor = Color(0xFF2C2C2C);
  
  // Text colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textLight = Color(0xFFFFFFFF);
  
  // Accent colors
  static const Color accentGreen = Color(0xFF4CAF50);
  static const Color accentBlue = Color(0xFF2196F3);
  static const Color accentOrange = Color(0xFFFF9800);
  static const Color accentRed = Color(0xFFF44336);
  static const Color accentPurple = Color(0xFF9C27B0);
  
  // Prayer time colors
  static const Color fajrColor = Color(0xFF1E88E5);
  static const Color dhuhrColor = Color(0xFFF57C00);
  static const Color asrColor = Color(0xFF43A047);
  static const Color maghribColor = Color(0xFFE53935);
  static const Color ishaColor = Color(0xFF5E35B1);
  
  // Gradient colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2D5016), Color(0xFF4A7C24)],
  );
  
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4AF37), Color(0xFFB8941F)],
  );
}



