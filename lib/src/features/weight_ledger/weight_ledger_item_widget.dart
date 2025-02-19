import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/weight_ledger/edit_weight_page.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/delete_entry_page.dart';
import '../../helpers/page_open_helper.dart';
import '../../res/app_colors.dart';

class WeightLedgerItemWidget extends StatelessWidget{
  final WeightModel weightLedger;
  final bool isDarkTheme;
  const WeightLedgerItemWidget({super.key, required this.weightLedger, required this.isDarkTheme});

  @override
  Widget build(BuildContext context) {
    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    final weightProvider = Provider.of<WeightProvider>(context);
    return Slidable(
      endActionPane: ActionPane(
        extentRatio: 0.35, // Adjust width
        motion: const BehindMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
              PageOpenHelper.openPageFromBottom(
                  context: context,
                  child: EditWeightPage(weight: weightLedger, isDarkTheme: isDarkTheme,));
            },
            backgroundColor: isDarkTheme ? Colors.white : Colors.black, // Red background
            // foregroundColor: Colors.white,
            icon: Icons.more_horiz_rounded, // Close (X) icon
            padding: EdgeInsets.zero, // Remove default padding

          ),
          SlidableAction(
            onPressed: (context) {
              PageOpenHelper.openPageFromBottom(
                  context: context,
                  child: DeleteEntryPage(title: "QUEST*", subTitle: "WEIGHT LEDGER", onConfirmTap: (){
                    weightProvider.removeWeightFromConsumption(weightLedger);
                  }));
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

        decoration: BoxDecoration(
          color: bgColor, // Dark background color
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(DateFormat('MMMM d, yyyy').format(weightLedger.dateTime),
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500,fontFamily: fontFamilyHelvetica)),
              Text(weightLedger.weight.toString(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                   )),
            ],
          ),
        ),
      ),
    );
  }
}