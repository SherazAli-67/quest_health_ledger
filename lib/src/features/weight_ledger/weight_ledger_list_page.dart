import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/food_ledger/widgets/food_ledger_item_widget.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/weight_ledger_item_widget.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';

class WeightLedgerListPage extends StatefulWidget{
  const WeightLedgerListPage({super.key});

  @override
  State<WeightLedgerListPage> createState() => _WeightLedgerListPageState();
}

class _WeightLedgerListPageState extends State<WeightLedgerListPage> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Consumer<WeightProvider>(builder: (ctx, weightProvider, _){
      // Map<DateTime, List<WeightModel>> groupedFoods = groupFoodsByDate(weightProvider.weightConsumed);

      return ListView.builder(
          itemCount: weightProvider.weightConsumed.length,
          itemBuilder: (ctx, index){
        return Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: WeightLedgerItemWidget(weightLedger: weightProvider.weightConsumed[index]),
        );
      });
     /* return ListView(
        children: groupedFoods.entries.map((entry) {
          DateTime date = entry.key;
          List<WeightModel> weightsOnDate = entry.value;
          return WeightLedgerItemWidget(dateTime: date, foodsLedger: weightsOnDate);
        }).toList(),
      );*/
    });
  }

  Map<DateTime, List<WeightModel>> groupFoodsByDate(List<WeightModel> foods) {
    Map<DateTime, List<WeightModel>> groupedFoods = {};

    for (var food in foods) {
      // debugPrint("Created at: ${food.createdAt}, Day: ${food.createdAt.day}");
      DateTime dateOnly = DateTime(food.dateTime.year, food.dateTime.month, food.dateTime.day);

      if (groupedFoods.containsKey(dateOnly)) {
        groupedFoods[dateOnly]!.add(food);
      } else {
        groupedFoods[dateOnly] = [food];
      }
    }

    return groupedFoods;
  }
}