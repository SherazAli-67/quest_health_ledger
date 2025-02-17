import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

import 'fasting_ledger_item_widget.dart';

class FastingLedgerPage extends StatelessWidget{
  const FastingLedgerPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ledgerProvider = Provider.of<FastingProvider>(context);
    final fastingLedgerList = ledgerProvider.completedFastList;
    fastingLedgerList.sort((a, b)=> b.endDateTime.compareTo(a.endDateTime));
    Map<String, List<FastModel>> groupedFasts = groupByMonth(fastingLedgerList);

    return groupedFasts.isEmpty ? const Center(child: Text("No Ledger Found",textAlign: TextAlign.center, style: AppTextStyles.headingTextStyle,),) : ListView.builder(
        itemCount: groupedFasts.keys.length,
        itemBuilder: (ctx, index){
          // String month = AppData.ledgerGroupedData.keys.elementAt(index);
          String monthYear = groupedFasts.keys.elementAt(index);
          List<FastModel> monthFasts = groupedFasts[monthYear]!;
      return Padding(
        padding: const EdgeInsets.only(bottom: 25.0),
        child: FastingLedgerItem(monthKey: monthYear, monthFasts: monthFasts,),
      );
    });
  }

  Map<String, List<FastModel>> groupByMonth(List<FastModel> fastingList) {
    Map<String, List<FastModel>> grouped = {};

    for (var model in fastingList) {
      String monthYear = DateFormat('MMMM, yyyy').format(model.startDateTime);

      if (!grouped.containsKey(monthYear)) {
        grouped[monthYear] = [];
      }
      grouped[monthYear]!.add(model);
    }

    return grouped;
  }
}

