import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import 'package:quest_health_ledger/src/helpers/filter_graph_data_helper.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../models/foods_model.dart';
import '../../../providers/theme_service_provider.dart';
import '../../../res/app_text_styles.dart';

class FoodGraphPage extends StatefulWidget{
  const FoodGraphPage({super.key});


  @override
  State<FoodGraphPage> createState() => _FoodGraphPageState();
}

class _FoodGraphPageState extends State<FoodGraphPage> {

  @override
  Widget build(BuildContext context) {
    final foodsProvider = Provider.of<FoodsProvider>(context);

    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    bool isDarkTheme = themeProvider.isDarkTheme;
    Color personalityColor = themeProvider.personalityColorHex;    Color bgColor = isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    return BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(builder: (ctx, state){

      return Container(
        padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color:bgColor
          ),
          child: LineChartSample(
            foods: getFilteredData(foodsProvider.foodsConsumed, state.tabIndex),
            caloriesLimit: foodsProvider.caloriesLimit,
            isDarkTheme: isDarkTheme,
            personalityColor: personalityColor,
          ));
    });
  }

  List<FoodsModel> getFilteredData(List<FoodsModel> foods,int tabIndex){
    if(tabIndex == 3){
      return FilterGraphDataHelper.filterFoodByYear(foods);
    }else if(tabIndex == 4){
      return FilterGraphDataHelper.filterFoodByMonth(foods);
    }else if(tabIndex == 5){
      return FilterGraphDataHelper.filterFoodsByWeek(foods);
    }else{
      return foods;
    }
  }
}

class LineChartSample extends StatefulWidget {
  final List<FoodsModel> foods;
  final double caloriesLimit;
  final bool isDarkTheme;
  final Color personalityColor;
  const LineChartSample(
      {super.key,
      required this.foods,
      required this.caloriesLimit,
      required this.isDarkTheme,
        required this.personalityColor
      });

  @override
  State<LineChartSample> createState() => _LineChartSampleState();
}

class _LineChartSampleState extends State<LineChartSample> {
  late TrackballBehavior _trackballBehavior;
  List<MapEntry<DateTime, int>> processedData = [];

  String? selectedDate;
  int? selectedCalories;

  @override
  void initState() {
    super.initState();
    _trackballBehavior = TrackballBehavior(
      enable: true,
      activationMode: ActivationMode.longPress,
      tooltipAlignment: ChartAlignment.center,
      lineWidth: 1.5,
      lineColor: widget.isDarkTheme ? Colors.white : Colors.black,
      lineDashArray: const [8, 8], // Dotted trackball line
      tooltipDisplayMode: TrackballDisplayMode.floatAllPoints,
      tooltipSettings:  const InteractiveTooltip(
        enable: false,
        textStyle: TextStyle(fontSize: 12),
      ),
    );
  
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor = widget.isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite;

    _processFoodData();
    return Column(
      children: [
        if (selectedDate != null && selectedCalories != null)
          Padding(padding: const EdgeInsets.all(10), child:  Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(selectedDate!, textAlign: TextAlign.center, style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
              const SizedBox(
                width: 10,
              ),
              const CircleAvatar(
                radius: 3,
                // backgroundColor: Colors.white,
              ),
              const SizedBox(
                width: 10,
              ),
              Text('$selectedCalories Cal', textAlign: TextAlign.center,  style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
            ],
          ),),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: bgColor,
            ),
            child: SfCartesianChart(
              margin: const EdgeInsets.only(right: 10),
              primaryXAxis: DateTimeAxis(
                dateFormat: DateFormat.MMMd(),
                majorGridLines: const MajorGridLines(width: 0),
                intervalType: DateTimeIntervalType.months,
                maximumLabels: 2, // Restricts to only two labels
                desiredIntervals: 1, // Forces only one interval
                minimum: widget.foods.isNotEmpty ? widget.foods.first.createdAt : null,
                maximum: widget.foods.isNotEmpty ? widget.foods.last.createdAt : null,
                labelIntersectAction: AxisLabelIntersectAction.hide,
                edgeLabelPlacement: EdgeLabelPlacement.shift,
              ),
              primaryYAxis: NumericAxis(
                minimum: 0,
                maximum: processedData.isNotEmpty
                    ? processedData.map((e) => e.value).reduce((a, b) => a > b ? a : b) + 500
                    : 2000,
                interval: 500,
                isVisible: true,
                majorGridLines: const MajorGridLines(width: 0, dashArray: <double>[5, 5]),
                labelStyle: const TextStyle(color: Colors.transparent, fontSize: 1),
                axisLine: const AxisLine(width: 0),
                tickPosition: TickPosition.inside,
                plotBands:  <PlotBand>[
                  PlotBand(
                    isVisible: true,
                    start: 1500,
                    end: 1500,
                    borderWidth: 1.5,
                    dashArray: const <double>[5, 5],
                    borderColor: AppColors.dividerColor,
                    text: widget.caloriesLimit.toString(),
                    textStyle: const TextStyle(fontSize: 12),
                    verticalTextAlignment: TextAnchor.start,
                    horizontalTextAlignment: TextAnchor.start,
                  ),
                ],
              ),
              series: <CartesianSeries<MapEntry<DateTime, int>, DateTime>>[
                LineSeries<MapEntry<DateTime, int>, DateTime>(
                  dataSource: processedData,
                  xValueMapper: (MapEntry<DateTime, int> data, _) => data.key,
                  yValueMapper: (MapEntry<DateTime, int> data, _) => data.value,
                  color: widget.personalityColor,
                  width: 2.5,
                  markerSettings: const MarkerSettings(isVisible: false),
                ),
              ],
              trackballBehavior: _trackballBehavior,
              onTrackballPositionChanging: (TrackballArgs args) {
                if (args.chartPointInfo.chartPoint != null &&
                    args.chartPointInfo.chartPoint!.y != null &&
                    args.chartPointInfo.chartPoint!.x != null) {
                  int caloriesCount = args.chartPointInfo.chartPoint!.y!.ceil();
                  String date = DateFormat('MMM d, yyyy').format(args.chartPointInfo.chartPoint!.x);

                  if (selectedDate != date || selectedCalories != caloriesCount) {
                    setState(() {
                      selectedDate = date;
                      selectedCalories = caloriesCount;
                    });
                  }
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  void _processFoodData() {
    Map<DateTime, int> groupedCalories = {};

    for (var food in widget.foods) {
      DateTime dateKey = DateTime(food.createdAt.year, food.createdAt.month, food.createdAt.day);
      if (groupedCalories.containsKey(dateKey)) {
        groupedCalories[dateKey] = groupedCalories[dateKey]! + food.caloriesCount;
      } else {
        groupedCalories[dateKey] = food.caloriesCount;
      }
    }

    // Sort the grouped data by date
    processedData = SplayTreeMap<DateTime, int>.from(groupedCalories).entries.toList();
  }
}