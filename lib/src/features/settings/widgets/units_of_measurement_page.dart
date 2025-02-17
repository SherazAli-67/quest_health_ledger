import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';

class UnitsOfMeasurementPage extends StatelessWidget {
  const UnitsOfMeasurementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WeightProvider>(builder: (ctx, weightService, _) {
      return Column(
        children: [
          SizedBox(
            height: 40,
            child: RadioListTile(
              splashRadius: 0,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              fillColor: WidgetStateProperty.all(Colors.white),
              value: "lbs",  // Unique value for pounds
              groupValue: weightService.selectedUnit,  // Use provider's state
              onChanged: (val) {
                weightService.setSelectedUnit(val as String);
              },
              title: const Text(
                "Pounds (lbs)",
                style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: Colors.white),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: RadioListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              fillColor: WidgetStateProperty.all(Colors.white),
              value: "kgs",  // Unique value for kilograms
              groupValue: weightService.selectedUnit,  // Use provider's state
              onChanged: (val) {
                weightService.setSelectedUnit(val as String);
              },
              title: const Text(
                "Kilograms (kgs)",
                style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: Colors.white),
              ),
            ),
          ),
        ],
      );
    });
  }
}