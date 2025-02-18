import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';

class AppTheme{
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: 'SF Pro',
    cardColor: AppColors.primaryBgColor,
    primaryColor: AppColors.primaryColorBlack,
    // dividerColor: dividerLightColor,
    // colorScheme: const ColorScheme.dark(primary: AppColors.primaryColorBlack,),
  );

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: 'SF Pro',
    // primaryColor: AppColors.primaryColorWhite,
    // dividerColor: dividerLightColor,
    // colorScheme: const ColorScheme.dark(primary: AppColors.primaryColorWhite,),
  );
}