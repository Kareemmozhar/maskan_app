import 'package:flutter/material.dart';
import 'dart:ui';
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
}