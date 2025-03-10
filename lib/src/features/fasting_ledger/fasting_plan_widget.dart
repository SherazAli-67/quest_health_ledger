import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';


class FastingPlanButton extends StatelessWidget {
  const FastingPlanButton({
    super.key,
    required this.isDarkTheme,
    required this.isActive,
    required this.onTap
  });
  final bool isDarkTheme;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color primaryBgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color bgColor = isActive && isDarkTheme ? Colors.white : isActive & !isDarkTheme ? Colors.black : primaryBgColor;
    return IconButton(
      style: IconButton.styleFrom(padding: EdgeInsets.zero),
      onPressed: onTap, icon: CircleAvatar(
      radius: 14,
      backgroundColor: bgColor,
      child: CircleAvatar(
        radius: 12,
        backgroundColor: isDarkTheme ? Colors.black : Colors.white,
        child: CircleAvatar(
          radius: 9,
          backgroundColor: bgColor,
        ),
      ),
    ),);
  }
}