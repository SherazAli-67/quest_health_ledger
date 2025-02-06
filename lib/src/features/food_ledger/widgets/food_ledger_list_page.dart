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
        }).toList(),
      );
    });
  }

  Map<DateTime, List<FoodsModel>> groupFoodsByDate(List<FoodsModel> foods) {
    Map<DateTime, List<FoodsModel>> groupedFoods = {};

    for (var food in foods) {
      // debugPrint("Created at: ${food.createdAt}, Day: ${food.createdAt.day}");
      DateTime dateOnly = DateTime(food.createdAt.year, food.createdAt.month, food.createdAt.day);

      if (groupedFoods.containsKey(dateOnly)) {
        groupedFoods[dateOnly]!.add(food);
      } else {
        groupedFoods[dateOnly] = [food];
      }
    }

    return groupedFoods;
  }
}