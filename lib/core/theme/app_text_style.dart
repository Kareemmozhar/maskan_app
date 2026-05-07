import 'package:flutter/material.dart';
import 'package:maskan_app/core/constants/app_colors.dart';


class AppTextStyle {
  // ----------------------- Normal (Regular) --------------------------
  static const ts20 = TextStyle(
    fontSize: 20,
    color: AppColors.primaryText, 
    fontWeight: FontWeight.normal,
  );

  static const ts14 = TextStyle(
    fontSize: 14,
    color: AppColors.secondText, 
  );

  // ----------------------- Bold (Heavy) --------------------------
  static const ts20bold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w900,
    color: AppColors.primaryText,
  );

  static const ts14bold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w900,
    color: AppColors.primaryText,
  );

  // ----------------------- SemiBold (Medium/W600) --------------------------
  static const ts20semibold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );

  static const ts14semibold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryText,
  );
  
  static const ts14hint = TextStyle(
    fontSize: 14,
    color: AppColors.hint,
  );
}