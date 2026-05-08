import 'package:flutter/material.dart';
class AppColors {
  static const primary = Color(0xFFB026FF);
  static const background = Color(0xFF121212);
  static const surface = Color(0xFF1E1E1E); // card

  static const primaryText = Color(0xFFFFFFFF); 
  static const secondText = Color(0xFFAAAAAA); 
  static const hint = Color(0xFF757575);       

  static const primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF3B0066)], 
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
 static Color bgColor = const Color(0xFF0B0B0F);
  static Color cardColor = const Color(0xFF1A1A1F);
  static Color primaryNeon = const Color(0xFF7B3FF2);
  static Color accentNeon = const Color(0xFF9D5CFF);
  static Color glowColor = const Color(0xFFB388FF).withOpacity(0.3);


}