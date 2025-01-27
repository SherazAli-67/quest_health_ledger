import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/features/fasting_ledger/graph/graph_chart_widget.dart';
import 'package:quest_health_ledger/src/models/fasting_data_model.dart';
import 'package:quest_health_ledger/src/providers/fasting_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:quest_health_ledger/src/res/app_text_styles.dart';

import '../../../models/fast_model.dart';

class GraphPage extends StatefulWidget{
  const GraphPage({super.key});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> {
  int selectedTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FastingProvider>(context);
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: AppColors.primaryBgColor,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(child: _buildTabWidget(tabIndex: 0, title: 'All'),),
                            const VerticalDivider()
                          ],
                    )),
                     Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(child: _buildTabWidget(tabIndex: 1, title: 'Year'),),
                            const VerticalDivider()
                          ],
                        )),
                     Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(child: _buildTabWidget(tabIndex: 2, title: 'Month'),),
                            const VerticalDivider()
                          ],
                        )),
                    const Text("Week", style: AppTextStyles.subHeadingTextStyle,)

                  ],
                ),
              ),
              const SizedBox(height: 10,),
              const Divider(),
              const Center(child: Padding(
                padding: EdgeInsets.all(10.0),
                child: Text("Oct 31, 2023 . 16:33 Hrs", style: AppTextStyles.headingTextStyle,),
              )),
              const Divider(),
              const SizedBox(height: 20,),
               Expanded(child: GraphChartWidget(fastingData: prepareData(provider.completedFastList),))
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabWidget({required int tabIndex, required String title}) {
    bool isSelected = selectedTabIndex == tabIndex;
    return GestureDetector(
      onTap: ()=> setState(() {
        selectedTabIndex = tabIndex;
      }),
      child: Container(
        alignment: Alignment.center,
        decoration: isSelected
            ? BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(5))
            : null,
        padding: const EdgeInsets.all(5),
        child: Text(
          title,
          style: AppTextStyles.subHeadingTextStyle.copyWith(
              color: isSelected ? Colors.black : Colors.white),
        ),
      ),
    );
  }

  List<FastingData> prepareData(List<FastModel> fastingList) {
    return fastingList.map((fast) {
      final hours = fast.endDateTime.difference(fast.startDateTime).inMinutes.toDouble();
      return FastingData(fast.startDateTime, hours);
    }).toList();
  }
}