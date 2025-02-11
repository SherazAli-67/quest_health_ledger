import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:quest_health_ledger/src/res/app_strings.dart';
import 'package:quest_health_ledger/src/widgets/delete_entry_page.dart';
import '../../helpers/page_open_helper.dart';
import '../../res/app_colors.dart';

class WeightLedgerItemWidget extends StatefulWidget{
  final DateTime dateTime;
  final List<WeightModel> foodsLedger;
  const WeightLedgerItemWidget({super.key, required this.dateTime, required this.foodsLedger});

  @override
  State<WeightLedgerItemWidget> createState() => _WeightLedgerItemWidgetState();
}

class _WeightLedgerItemWidgetState extends State<WeightLedgerItemWidget> {

  @override
  void initState() {

    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        extentRatio: 0.35, // Adjust width
        motion: const BehindMotion(),
        children: [
          SlidableAction(
            onPressed: (context) {
             /* PageOpenHelper.openPageFromBottom(
                  context: context,
                  child: EditWeightPage(weight: widget.foodsLedger[0],));*/
            },
            backgroundColor: Colors.white, // Red background
            // foregroundColor: Colors.white,
            icon: Icons.more_horiz_rounded, // Close (X) icon

            padding: EdgeInsets.zero, // Remove default padding

          ),
          SlidableAction(
            onPressed: (context) {
              PageOpenHelper.openPageFromBottom(
                  context: context,
                  child: DeleteEntryPage(title: "QUEST*", subTitle: "WEIGHT LEDGER", onConfirmTap: (){
                    // context.read<WeightProvider>().removeWeightFromConsumption()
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
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.primaryBgColor, // Dark background color
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(DateFormat('MMMM d, yyyy').format(widget.dateTime),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500,color: Colors.white,fontFamily: fontFamilyHelvetica)),
            Text(caloriesCount.toString(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,)),
          ],
        ),
      ),
    );
  }

  int get caloriesCount {
    int weightCount = 0;
    for (var food in widget.foodsLedger) {
      weightCount+= food.weight;
    }
    return weightCount;
  }
}