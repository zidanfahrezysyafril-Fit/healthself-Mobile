import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF027587); // Logo deep teal
  static const Color secondary = Color(0xFF0393AA); // Lighter logo teal
  static const Color accent = Color(0xFFFF6584); // Soft pink accent
  
  static const Color background = Color(0xFFF4F7FA); // Soft bluish white
  static const Color surface = Color(0xFFFFFFFF);
  static const Color glassSurface = Color(0x99FFFFFF); // For glassmorphism
  
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFB74D);
  static const Color success = Color(0xFF4CAF50);

  static const Color textPrimary = Color(0xFF2D3748); 
  static const Color textSecondary = Color(0xFF718096); 

  // Premium Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF027587), Color(0xFF04A8C4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF0393AA), Color(0xFF05C2E2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFF9FAFB)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
