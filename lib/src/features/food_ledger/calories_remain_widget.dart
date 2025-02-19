import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';

import '../../res/app_colors.dart';
import '../../widgets/calories_progress_bar.dart';

class CaloriesRemainWidget extends StatelessWidget{
  const CaloriesRemainWidget({super.key, required this.toggleCardTap});
  final VoidCallback toggleCardTap;

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return Consumer<FoodsProvider>(builder: (ctx, foodLedger, _){
      int? limit = foodLedger.caloriesLimit;
      List<FoodsModel> foodsConsumed = foodLedger.foodsConsumed;
      int caloriesCount = 0;

      for (var food in foodsConsumed) {
        caloriesCount+= food.caloriesCount;
      }
      int remainingCalories = limit - caloriesCount;
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: bgColor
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
                  child: Icon(Icons.more_horiz_rounded,),
                ),
              ),
            ),
            Text(remainingCalories < 0 ? "${remainingCalories.abs()} Calories Over" : "$remainingCalories Calories Remain", style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w600, ),),
            const SizedBox(height: 10,),
            CalorieProgressBar(currentCalories: caloriesCount, goalCalories: limit, progressColor: isDarkTheme ? AppColors.progressBlueColor : AppColors.progressRedColor,)
          ],
        ),
      );
      // return _buildRemainingCaloriesWidget(limit: limit, consumed: caloriesCount);
      /*  limit != null
            ? _buildRemainingCaloriesWidget(limit: limit, consumed: caloriesCount)
            : _buildDefaultWidget();*/
    });
  }

/* Widget _buildDefaultWidget() {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: List.generate(3, (index){
                  return const Padding(
                    padding: EdgeInsets.only(right: 4.0),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: Colors.white,
                    ),
                  );
                }),
              ),
              const SizedBox(width: 10,),
              const Text("Calories Remain", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w600, color: Colors.white),),

            ],
          ),
          const SizedBox(height: 10,),
          const CalorieProgressBar(currentCalories: 0, goalCalories: 1000, isEmpty: true,)
        ],
      ),
    );
  }

 Widget _buildRemainingCaloriesWidget({required int limit, required int consumed}) {
    int remainingCalories = limit - consumed;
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
          Text(remainingCalories < 0 ? "${remainingCalories.abs()} Calories Over" : "$remainingCalories Calories Remain", style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w600, color: Colors.white),),
          const SizedBox(height: 10,),
          CalorieProgressBar(currentCalories: consumed, goalCalories: limit)
        ],
      ),
    );
  }*/
}