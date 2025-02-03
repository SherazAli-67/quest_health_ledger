import 'package:flutter/material.dart';

import '../../res/app_colors.dart';
import '../../widgets/calories_progress_bar.dart';

class CaloriesRemainWidget extends StatelessWidget{
  const CaloriesRemainWidget({super.key, required this.toggleCardTap});
  final VoidCallback toggleCardTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryBgColor,
      ),
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          GestureDetector(
            onTap: toggleCardTap,
            child: const Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.only(top: 5.0, right: 8),
                child: Icon(Icons.more_horiz_rounded,color: Colors.white,),
              ),
            ),
          ),
          const Text("501 Calories Remain", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600, color: Colors.white),),
          const SizedBox(height: 10,),
          const CalorieProgressBar(currentCalories: 999, goalCalories: 1500)
        ],
      ),
    );
  }
}