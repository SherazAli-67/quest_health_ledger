import 'package:flutter/material.dart';
import 'package:quest_health_ledger/src/data/app_data.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_icons.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

class LedgerPage extends StatefulWidget{
  const LedgerPage({super.key});

  @override
  State<LedgerPage> createState() => _LedgerPageState();
}

class _LedgerPageState extends State<LedgerPage> {

  final Map<String, bool> expandedState = {};


  @override
  void initState() {
    super.initState();
    for (var key in AppData.ledgerGroupedData.keys) {
      expandedState[key] = false;
    }
  }
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: AppData.ledgerGroupedData.keys.length,
        itemBuilder: (ctx, index){
          String month = AppData.ledgerGroupedData.keys.elementAt(index);
      return Padding(
        padding: const EdgeInsets.only(bottom: 25.0),
        child: LedgerItemWidget(monthKey: month),
      );
    });
  }
}

class LedgerItemWidget extends StatefulWidget{
  final String monthKey;
  const LedgerItemWidget({super.key, required this.monthKey});

  @override
  State<LedgerItemWidget> createState() => _LedgerItemWidgetState();
}

class _LedgerItemWidgetState extends State<LedgerItemWidget> {
  bool viewMore = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(firstChild: _buildCollapsedWidget(widget.monthKey),
        secondChild: _buildExpandedWidget(widget.monthKey),
        crossFadeState: viewMore ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        duration: const Duration(milliseconds: 400),);
  }

  _buildCollapsedWidget(String key) {
    return GestureDetector(
      onTap: () => setState(() => viewMore = !viewMore),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(key, style: AppTextStyles.headingTextStyle,),
            Image.asset(AppIcons.icTimeRemaining, height: 25,)
          ],
        ),
      ),
    );
  }

  _buildExpandedWidget(String month) {
    return Column(
      children: [
        _buildCollapsedWidget(month),
        const SizedBox(height: 10,),
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: AppData.ledgerGroupedData[month]!.map((item) {
          return Container(
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryBgColor,
              borderRadius: BorderRadius.circular(5)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item['date']!, style: const TextStyle(fontSize: 20,color: Colors.white)),
                Text(item['time']!, style: const TextStyle(fontSize: 20,color: Colors.white,)),

              ],
            ),
          );
        }).toList(),
          ),
        ),
      ],
    );
  }
}