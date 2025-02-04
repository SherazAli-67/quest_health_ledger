import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_ledger_item_widget.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';

class FoodLedgerListPage extends StatefulWidget{
  const FoodLedgerListPage({super.key});

  @override
  State<FoodLedgerListPage> createState() => _FoodLedgerListPageState();
}

class _FoodLedgerListPageState extends State<FoodLedgerListPage> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodsProvider>(builder: (ctx, foodsProvider, _){
      Map<DateTime, List<FoodsModel>> groupedFoods = groupFoodsByDate(foodsProvider.foodsConsumed);

      return ListView(
        children: groupedFoods.entries.map((entry) {
          DateTime date = entry.key;
          List<FoodsModel> foodsOnDate = entry.value;


          return FoodLedgerItemWidget(dateTime: date, foodsLedger: foodsOnDate);

          /*bool isTodayDate = isToday(date);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: ListTileTheme(
              // tileColor: isTodayDate ? AppColors.progressBlueColor : AppColors.primaryBgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              ),
              child: ExpansionTile(
                title: isTodayDate? Text("Today, ${DateFormat('MMM d, yyyy').format(date)}", style: TextStyle(fontSize: 18,  color: Colors.black),) :  Text(DateFormat('yyyy-MM-dd').format(date), style: const TextStyle(fontSize: 18,),),
                trailing: Text('200', style: const TextStyle(fontSize: 18, fontFamily: fontFamilyHelvetica),),
                expansionAnimationStyle: AnimationStyle(duration: const Duration(milliseconds: 600)),
                backgroundColor: AppColors.primaryBgColor,
                children: foodsOnDate.map((food) {
                  return Container(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    margin: EdgeInsets.only(bottom: 10),
                    child: Slidable(
                      endActionPane: ActionPane(
                        extentRatio: 0.15, // Adjust width
                        motion: const BehindMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (context) {
                              *//*PageOpenHelper.openPageFromBottom(
                                  context: context,
                                  child: DeleteEntryPage(
                                      title: "QUEST*",
                                      subTitle: "ASTING LEDGER",
                                      onConfirmTap: () {
                                        *//**//* context.read<FastingProvider>().removeFast(fast);
                                    Navigator.pop(context, true);*//**//*
                                      }));*//*
                            },
                            backgroundColor: AppColors.darkRedColor, // Red background
                            foregroundColor: Colors.white,
                            icon: Icons.cancel_outlined, // Close (X) icon
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            padding: EdgeInsets.zero, // Remove default padding

                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 10),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBgColor, // Dark background color
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(food.foodName,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white,fontFamily: fontFamilyHelvetica)),
                            Text(food.caloriesCount.toString(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,)),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ) ;*/
        }).toList(),
      );
    });
  }

  Map<DateTime, List<FoodsModel>> groupFoodsByDate(List<FoodsModel> foods) {
    Map<DateTime, List<FoodsModel>> groupedFoods = {};

    for (var food in foods) {
      // Extract date only (year, month, day)
      DateTime dateOnly = DateTime(food.createdAt.year, food.createdAt.month, food.createdAt.day);

      if (groupedFoods.containsKey(dateOnly)) {
        groupedFoods[dateOnly]!.add(food);
      } else {
        groupedFoods[dateOnly] = [food];
      }
    }

    return groupedFoods;
  }

  bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }
}