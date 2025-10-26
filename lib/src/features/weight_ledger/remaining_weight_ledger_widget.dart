import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';

class RemainingWeightWidget extends StatelessWidget{
  const RemainingWeightWidget({super.key, required this.toggleCardTap});
  final VoidCallback toggleCardTap;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    bool isDarkTheme = themeProvider.isDarkTheme;
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color progressColor = themeProvider.personalityColorHex;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;
    Size size = MediaQuery.of(context).size;
    return Consumer<WeightProvider>(builder: (ctx, weightProviderService, _){
      String weightString = weightProviderService.selectedUnit;
      int currentLBS = 0;
      if(weightProviderService.weightConsumed.isNotEmpty){
        currentLBS  = weightProviderService.weightConsumed.first.weight;
      }
      return Container(
        height: size.height*0.16,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 20,),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: bgColor
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(child:  Padding(
                padding: const EdgeInsets.only(right: 10.0, left: 10, bottom: 10),
                child: Column(
                  children: [
                    Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Icon(
                              Icons.more_horiz_rounded,
                              color: bgColor
                          ),
                        )),
                    Text("Current", style: TextStyle(fontSize: 16, fontFamily: fontFamilyHelvetica, color: textIconColor),),
                    currentLBS == 0
                        ?  Text("•••", style: TextStyle(fontSize: 28, fontFamily: fontFamilyHelvetica, color: textIconColor),)
                        : Text(
                      "$currentLBS $weightString",
                      style: TextStyle(fontSize: 28, fontFamily: fontFamilyHelvetica, color: progressColor),),
                    _buildWeightConsumedWidget(weightProvider: weightProviderService, textIconColor: textIconColor)
                  ],
                ),
                )),
                const VerticalDivider(),
              Expanded(child: Padding(
                padding: const EdgeInsets.only(right: 10.0, left: 10, bottom: 0),
                child: Column(
                  children: [
                    Align(
                        alignment: Alignment.topRight,
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: GestureDetector(
                              onTap: toggleCardTap,
                              child: Icon(
                                Icons.more_horiz_rounded,
                                color: isDarkTheme ? Colors.white : Colors.black,
                              ),
                            ),
                          )),
                    Text("Goal", style: TextStyle(fontSize: 16, fontFamily: fontFamilyHelvetica,  color: textIconColor),),
                    Text("${weightProviderService.weightGoal} $weightString", style: TextStyle(fontSize: 28, fontFamily: fontFamilyHelvetica, color: progressColor),),
                    _buildRemainingWeightWidget(currentWeight: weightProviderService.weightGoal - currentLBS,textIconColor: textIconColor)                              ],
                ),
              )
              ),
            ],
          ),
        )
      );
    });
  }

  Widget _buildWeightConsumedWidget({required WeightProvider weightProvider, required Color textIconColor}){
    int totalWeightConsumed = 0;

    /*DateTime now = DateTime.now();
    List<WeightModel> todaysWeight = weightProvider.weightConsumed
        .where((weight) =>
            weight.dateTime.year == now.year &&
            weight.dateTime.month == now.month &&
            weight.dateTime.day == now.day)
        .toList();
    for (var weight in todaysWeight) {
      totalWeightConsumed += weight.weight;
    }*/

    // int weight =  weightProvider.weightGoal == 0 ? 100 :weightProvider.weightGoal - totalWeightConsumed;
   int weight= weightProvider.weightConsumed.last.weight;
    return weight == 0
        ? Text(
            "No Weight Recorded",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: textIconColor),
          )
        : weight < 0
            ? Text(
                "${weight.abs()} lbs Over Goal",
      textAlign: TextAlign.center,
                style:  TextStyle(fontSize: 16, color: textIconColor),
              )
            :  Text(
      "Weight",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16, color: textIconColor),
    );
  }

  Widget _buildRemainingWeightWidget({required int currentWeight, required Color textIconColor}){

    return currentWeight == 0
        ?  Text(
      "Weight",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16, color: textIconColor),
    )
        : currentWeight > 0
        ? Text(
      "${currentWeight.abs()} lbs Remaining",
      textAlign: TextAlign.center,
      style:  TextStyle(fontSize: 16,  color: textIconColor),
    )
        : Text(
      "Weight",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16,  color: textIconColor),
    );
  }
}
