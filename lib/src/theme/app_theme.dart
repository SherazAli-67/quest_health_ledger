import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';

class AppTheme{
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: fontFamilySFProRounded,
    cardColor: AppColors.primaryBgColor,
    primaryColor: AppColors.primaryColorBlack,
    // dividerColor: dividerLightColor,
    // colorScheme: const ColorScheme.dark(primary: AppColors.primaryColorBlack,),
  );

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: fontFamilySFProRounded,
    // primaryColor: AppColors.primaryColorWhite,
    // dividerColor: dividerLightColor,
    // colorScheme: const ColorScheme.dark(primary: AppColors.primaryColorWhite,),
  );
}