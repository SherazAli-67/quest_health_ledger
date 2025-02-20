import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';

class UnitsOfMeasurementPage extends StatelessWidget {
  const UnitsOfMeasurementPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isDarkTheme = Provider.of<ThemeServiceProvider>(context).isDarkTheme;
    Color textIconColor = isDarkTheme ? Colors.white : Colors.black;

    return Consumer<WeightProvider>(builder: (ctx, weightService, _) {
      return Column(
        children: [
          SizedBox(
            height: 40,
            child: RadioListTile(
              splashRadius: 0,
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              fillColor: WidgetStateProperty.all(textIconColor),
              value: "lbs",  // Unique value for pounds
              groupValue: weightService.selectedUnit,  // Use provider's state
              onChanged: (val) {
                weightService.setSelectedUnit(val as String);
              },
              title:  Text(
                "Pounds (lbs)",
                style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: RadioListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              fillColor: WidgetStateProperty.all(textIconColor),
              value: "kgs",  // Unique value for kilograms
              groupValue: weightService.selectedUnit,  // Use provider's state
              onChanged: (val) {
                weightService.setSelectedUnit(val as String);
              },
              title:  Text(
                "Kilograms (kgs)",
                style: TextStyle(fontSize: 14, fontFamily: fontFamilyHelvetica, color: textIconColor),
              ),
            ),
          ),
        ],
      );
    });
  }
}