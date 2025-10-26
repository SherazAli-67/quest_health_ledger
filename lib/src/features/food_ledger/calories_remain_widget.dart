import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/helpers/formating_helper.dart';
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
    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    bool isDarkTheme = themeProvider.isDarkTheme;
    Color personalityColor = themeProvider.personalityColorHex;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Size size = MediaQuery.of(context).size;
    return Consumer<FoodsProvider>(builder: (ctx, foodLedger, _){
      double? limit = foodLedger.caloriesLimit;
      List<FoodsModel> foodsConsumed = foodLedger.foodsConsumed;
      double caloriesCount = 0;

      for (var food in foodsConsumed) {
        DateTime now = DateTime.now();
        if(food.createdAt.year == now.year && food.createdAt.month == now.month && food.createdAt.day == now.day){
          caloriesCount+= food.countUnit * food.caloriesCount;
        }
      }
      double remainingCalories = limit - caloriesCount;
      return Container(
        width: double.infinity,
        height: size.height*0.15,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: bgColor
        ),
        padding: const EdgeInsets.only(bottom: 10),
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
            Text(
              remainingCalories < 0
                  ? "${FormatingHelper.formatDouble(remainingCalories)} Calories Over"
                  : "${FormatingHelper.formatDouble(remainingCalories)} Calories Remain",
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10,),
            CalorieProgressBar(
              currentCalories: caloriesCount,
              goalCalories: limit,
              progressColor: personalityColor,
            )
          ],
        ),
      );
    });
  }

}