import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';

class RemainingWeightWidget extends StatelessWidget{
  const RemainingWeightWidget({super.key, required this.toggleCardTap});
  final VoidCallback toggleCardTap;

  @override
  Widget build(BuildContext context) {
    return Consumer<WeightProvider>(builder: (ctx, weightProviderService, _){
      int currentLBS = weightProviderService.totalWeightConsumed;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.primaryBgColor
              ),
              child:  IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                           Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                style: IconButton.styleFrom(

                                  padding:  EdgeInsets.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: null, icon: const Icon(Icons.more_horiz_rounded,color: AppColors.primaryBgColor,),)
                          ),
                           Padding(
                            padding: const EdgeInsets.only(right: 10.0, left: 10, bottom: 10),
                            child: Column(
                              children: [
                                const Text("Current", style: TextStyle(fontSize: 16, fontFamily: fontFamilyHelvetica, color: Colors.white),),
                                currentLBS == 0
                                    ? const Icon(
                                        Icons.more_horiz_rounded,
                                        size: 35,
                                      )
                                    : Text(
                                        "$currentLBS lbs",
                                        style: const TextStyle(
                                            fontSize: 28,
                                            fontFamily: fontFamilyHelvetica,
                                            color: AppColors.lightBlueColor),
                                      ),
                                _buildWeightConsumedWidget(weightProvider: weightProviderService)
                              ],
                            ),
                          )

                        ],
                      ),
                    ),
                    const VerticalDivider(color: AppColors.dividerColor,),
                    Expanded(
                      child: Column(
                        children: [
                          Align(
                              alignment: Alignment.topRight,
                              child: IconButton(onPressed: toggleCardTap, icon: const Icon(Icons.more_horiz_rounded,color: Colors.white,),)
                          ),
                           Padding(
                             padding: const EdgeInsets.only(right: 10.0, left: 10, bottom: 10),
                            child: Column(
                              children: [
                                const Text("Goal", style: TextStyle(fontSize: 16, fontFamily: fontFamilyHelvetica, color: Colors.white),),
                                Text("${weightProviderService.weightGoal} lbs", style: const TextStyle(fontSize: 28, fontFamily: fontFamilyHelvetica, color: AppColors.lightBlueColor),),
                                _buildRemainingWeightWidget(weightProvider: weightProviderService)                              ],
                            ),
                          )

                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildWeightConsumedWidget({required WeightProvider weightProvider}){
    int totalWeightConsumed = 0;

    for (var weight in weightProvider.weightConsumed) {
      totalWeightConsumed += weight.weight;
    }

    int weight =  weightProvider.weightGoal == 0 ? 100 :weightProvider.weightGoal - totalWeightConsumed;
    return totalWeightConsumed == 0
        ? const Text(
            "No Weight Recorded",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          )
        : weight < 0
            ? Text(
                "${weight.abs()} lbs Over Goal",
      textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              )
            : const Text(
      "Weight",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16),
    );
  }

  Widget _buildRemainingWeightWidget({required WeightProvider weightProvider}){
    int totalWeightConsumed = 0;

    for (var weight in weightProvider.weightConsumed) {
      totalWeightConsumed += weight.weight;
    }

    int weight =  weightProvider.weightGoal == 0 ? 100 :weightProvider.weightGoal - totalWeightConsumed;

    return totalWeightConsumed == 0
        ? const Text(
      "Weight",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16),
    )
        : weight > 0
        ? Text(
      "${weight.abs()} lbs Remaining",
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 16),
    )
        : const Text(
      "Weight",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16),
    );
  }
}
