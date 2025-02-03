import 'package:flutter/cupertino.dart';
import 'package:quest_health_ledger/src/data/app_data.dart';
import 'package:quest_health_ledger/src/models/foods_model.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

import '../../fasting_ledger/ledger_page/ledger_item_widget.dart';

class FoodLedgerListPage extends StatelessWidget{
  const FoodLedgerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("Foods Ledger Page In-Progress", style: AppTextStyles.subHeadingTextStyle,),);
   /* return ListView.builder(
        itemCount: AppData.ledgerList.length,
        itemBuilder: (ctx, index){
          DateTime date = AppData.ledgerList[index]['date'];
          List<FoodsModel> = AppData.ledgerList[index]['date'];

          return Padding(
            padding: const EdgeInsets.only(bottom: 25.0),
            child: LedgerItemWidget(monthKey: monthYear, monthFasts: monthFasts,),
          );
    });*/
  }

}