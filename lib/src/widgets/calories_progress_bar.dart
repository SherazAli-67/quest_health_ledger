import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';

class CalorieProgressBar extends StatelessWidget {
  final int currentCalories;
  final int goalCalories;

  const CalorieProgressBar({
    super.key,
    required this.currentCalories,
    required this.goalCalories,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double progress = (currentCalories / goalCalories).clamp(0.0, 1.0);
    double maxWidth = size.width*0.8; // Adjust as needed

    return Stack(
      children: [
        // Background Bar
        Container(
          width: maxWidth,
          height: 40,

          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
        // Animated Progress
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          width: maxWidth * progress,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.progressBlueColor,
            borderRadius: BorderRadius.circular(99),
          ),
          alignment: Alignment.center,
          child: Text(
            "$currentCalories Cal",
            style: const TextStyle(fontSize: 18, color: AppColors.primaryBgColor,),
          ),
        ),
        // Total Calories Goal
        Positioned(
          right: 20,
          top: 0,
          bottom: 0,
          child: Center(
            child: Text(
              "$goalCalories",
              style: const TextStyle(fontSize: 18, color: AppColors.primaryBgColor,),
            ),
          ),
        ),
      ],
    );
  }
}