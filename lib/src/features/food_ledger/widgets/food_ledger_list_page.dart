import 'dart:collection';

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
      Map<DateTime, List<FoodsModel>> groupedFoods = groupFoodsByMonthOrDate(foodsProvider.foodsConsumed);
     /* DateTime now = DateTime.now();
      List<FoodsModel> todaysFoods = foodsProvider.foodsConsumed.where((food) =>
          food.createdAt.year == now.year &&
          food.createdAt.month == now.month && food.createdAt.day == now.day).toList();
      groupedFoods[DateTime.now()] = todaysFoods;*/
      return Column(
        children: [
          /*FoodLedgerItemWidget(dateTime: now, foodsLedger: todaysFoods ),
          const SizedBox(height: 10,),*/

          Expanded(
            child: ListView(
              children: groupedFoods.entries.map((entry) {
                DateTime date = entry.key;
                List<FoodsModel> foodsOnDate = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: FoodLedgerItemWidget(dateTime: date, foodsLedger: foodsOnDate),
                );
              }).toList(),
            ),
          ),
        ],
      );
    });
  }

  Map<DateTime, List<FoodsModel>> groupFoodsByMonthOrDate(List<FoodsModel> foods) {
    if (foods.isEmpty) return {}; // Return empty if no data

    DateTime now = DateTime.now();
    Set<String> uniqueMonths = foods.map((food) => "${food.createdAt.year}-${food.createdAt.month}").toSet();

    Map<DateTime, List<FoodsModel>> groupedFoods = {};

    if (uniqueMonths.length == 1) {
      // Case 1: All entries are in the same month -> Group by Date
      for (var food in foods) {
        DateTime dateOnly = DateTime(food.createdAt.year, food.createdAt.month, food.createdAt.day);

        if (groupedFoods.containsKey(dateOnly)) {
          groupedFoods[dateOnly]!.add(food);
        } else {
          groupedFoods[dateOnly] = [food];
        }
      }

      // Extract today's foods and remove them from the map
      List<FoodsModel>? todaysFoods = groupedFoods.remove(DateTime(now.year, now.month, now.day));

    } else {
      // Case 2: Entries span multiple months -> Group by Month
      for (var food in foods) {
        DateTime monthKey = DateTime(food.createdAt.year, food.createdAt.month, foods.last.createdAt.day);

        if (groupedFoods.containsKey(monthKey)) {
          groupedFoods[monthKey]!.add(food);
        } else {
          groupedFoods[monthKey] = [food];
        }
      }

      // Remove the current month if it exists in the map
      DateTime currentMonthKey = groupedFoods.keys.firstWhere(
            (key) => key.year == now.year && key.month == now.month,
        orElse: () => DateTime(0), // Dummy value if not found
      );

      if (currentMonthKey.year != 0) {
        groupedFoods.remove(currentMonthKey);
      }
    }

    // Extract today's foods
    List<FoodsModel> todaysFoods = foods.where((food) =>
    food.createdAt.year == now.year &&
        food.createdAt.month == now.month &&
        food.createdAt.day == now.day).toList();

    // ✅ Create a new LinkedHashMap and insert today's food at the top
    LinkedHashMap<DateTime, List<FoodsModel>> orderedGroupedFoods = LinkedHashMap();

    if (todaysFoods.isNotEmpty) {
      orderedGroupedFoods[DateTime.now()] = todaysFoods;
    }

    // ✅ Add all other grouped foods
    orderedGroupedFoods.addAll(groupedFoods);

    return orderedGroupedFoods;
  }

/*  Map<DateTime, List<FoodsModel>> groupFoodsByMonthOrDate(List<FoodsModel> foods) {
    if (foods.isEmpty) return {}; // Return empty if no data

    DateTime now = DateTime.now();
    // Extract unique months from the list
    Set<String> uniqueMonths = foods.map((food) => "${food.createdAt.year}-${food.createdAt.month}").toSet();

    Map<DateTime, List<FoodsModel>> groupedFoods = {};

    if (uniqueMonths.length == 1) {
      // Case 1: All entries are in the same month -> Group by Date

      for (var food in foods) {
        DateTime dateOnly = DateTime(food.createdAt.year, food.createdAt.month, food.createdAt.day);

        if (groupedFoods.containsKey(dateOnly)) {
          groupedFoods[dateOnly]!.add(food);
        } else {
          groupedFoods[dateOnly] = [food];
        }
      }

      //removing today records as it maintained in the calling widget
      List<FoodsModel> ? todayFoods = groupedFoods[DateTime(now.year, now.month, now.day)];
      if(todayFoods != null){
        groupedFoods.remove(DateTime(now.year, now.month, now.day));
      }
    } else {
      // Case 2: Entries span multiple months -> Group by Month
      for (var food in foods) {
        DateTime monthKey = DateTime(food.createdAt.year, food.createdAt.month, foods[foods.length-1].createdAt.day);
        if (groupedFoods.containsKey(monthKey)) {
          groupedFoods[monthKey]!.add(food);
        } else {
          groupedFoods[monthKey] = [food];
        }
      }

      DateTime now = DateTime.now();
      DateTime currentMonthKey = groupedFoods.keys.firstWhere(
            (key) => key.year == now.year && key.month == now.month,
        orElse: () => DateTime(0), // Dummy value if not found
      );

      if (currentMonthKey.year != 0) {
        groupedFoods.remove(currentMonthKey);
      }
    }

    return groupedFoods;
  }*/
}