import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/helpers/formating_helper.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';

class CalorieProgressBar extends StatelessWidget {
  final double currentCalories;
  final double goalCalories;
  final bool isEmpty;
  final Color progressColor;
  const CalorieProgressBar({
    super.key,
    required this.currentCalories,
    required this.goalCalories,
    this.isEmpty = false,
    required this.progressColor
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double progressValue = (currentCalories / goalCalories).clamp(0.0, 1.0);
    double progress = progressValue != 0 ? progressValue > 0.15 ? progressValue : 0.14 :0 ;
    double maxWidth = size.width*0.8; // Adjust as needed
    bool isCompleted = currentCalories >= goalCalories;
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
            color: currentCalories > goalCalories ? AppColors.colorRed : progressColor,
            borderRadius: BorderRadius.circular(99),
          ),
          alignment: Alignment.center,
          child: Text(
            "$currentCalories Cal",
            textAlign: TextAlign.center,
            style: isCompleted
                ?  const TextStyle(
                fontSize:  18,
                fontFamily: fontFamilyHelvetica,
                color: Colors.white)
                :  TextStyle(
              fontSize:progress > .3 ? 18 : 14,
              color: Colors.white,
            ),
          ),
        ),
        // Total Calories Goal
        if(!isCompleted)
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: Text(
                isEmpty ? "" : FormatingHelper.formatDouble(goalCalories),
                style: const TextStyle(fontSize: 18, color: AppColors.primaryBgColor,),
              ),
            ),
          ),
      ],
    );
  }
}