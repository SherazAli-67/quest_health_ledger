import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/data/app_data.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/fasting_plan_widget.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/title_row_widget.dart';

class FastingPlansPage extends StatelessWidget{
  const FastingPlansPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;

    return Scaffold(
      backgroundColor: isDarkTheme ? Colors.black : Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              const TitleRowWidget(pageTitle: "FASTING PLANS", title: 'QUEST*',),
              const SizedBox(height: 20,),
              Consumer<FastingProvider>(builder: (ctx, fastingProvider, _){
                return Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(0),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 1,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                    ),
                    itemCount: AppData.fastingPlans.length,
                    itemBuilder: (context, index) {
                      String plan = AppData.fastingPlans[index];
                      bool isSelected = fastingProvider.selectedPlan == plan;

                      return GestureDetector(
                        onTap: () => fastingProvider.updateSelectedFastingPlan(fastingPlan: plan),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite,
                            borderRadius: BorderRadius.circular(10),
                            border: isSelected ? Border.all(color: isDarkTheme ? Colors.white : Colors.black, width: 2) : null,
                            boxShadow: isSelected
                                ? [
                              BoxShadow(
                                color: isDarkTheme ? Colors.white: Colors.black,
                                blurRadius: 4,
                                spreadRadius: 1,
                              )
                            ] : [],
                          ),
                          child: Text(
                            plan,
                            style: TextStyle(fontSize: 22, fontFamily: fontFamilyHelvetica, fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
              AppBar(
                elevation: 0,
                leading: const SizedBox(),
                backgroundColor: Colors.transparent,
                title: const Text("ACME X LLC", style: TextStyle(fontSize: 11, fontFamily: fontFamilyHelvetica),),
                actions: [
                  FastingPlanButton(isDarkTheme: isDarkTheme, isActive: true, onTap: (){
                    Navigator.of(context).pop();
                  },)
                ],
              )
            ],
          ),
        )
      ),
    );
  }
}