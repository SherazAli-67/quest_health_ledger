import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/providers/foods_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../models/foods_model.dart';
import '../../../res/app_text_styles.dart';

class FoodGraphPage extends StatefulWidget{
  const FoodGraphPage({super.key});


  @override
  State<FoodGraphPage> createState() => _FoodGraphPageState();
}

class _FoodGraphPageState extends State<FoodGraphPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodsProvider>(builder: (ctx, foodsProvider, _){
      return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: AppColors.primaryBgColor
          ),
          child: Column(
            children: [
               Padding(padding: const EdgeInsets.all(10), child:  Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text('Feb 5', textAlign: TextAlign.center, style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
                  const SizedBox(
                    width: 10,
                  ),
                   const CircleAvatar(
                    radius: 3,
                    backgroundColor: Colors.white,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text('1035 Cal', textAlign: TextAlign.center,  style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
                ],
              ),),
              Expanded(child: LineChartSample(foods: foodsProvider.foodsConsumed, caloriesLimit: foodsProvider.caloriesLimit ??  2000,)),
            ],
          ));
    });
  }
}

class LineChartSample extends StatefulWidget {
  final List<FoodsModel> foods;
  final int caloriesLimit;
  const LineChartSample({super.key, required this.foods, required this.caloriesLimit});

  @override
  State<LineChartSample> createState() => _LineChartSampleState();
}

class _LineChartSampleState extends State<LineChartSample> {
  late TrackballBehavior _trackballBehavior;
  List<MapEntry<DateTime, int>> processedData = [];

  @override
  void initState() {
    super.initState();
    _trackballBehavior = TrackballBehavior(
      enable: true,
      activationMode: ActivationMode.longPress,
      tooltipAlignment: ChartAlignment.center,
      lineWidth: 1.5,
      lineColor: Colors.white,
      lineDashArray: const [8, 8], // Dotted trackball line
      tooltipDisplayMode: TrackballDisplayMode.floatAllPoints,
      tooltipSettings: const InteractiveTooltip(
        enable: true,
        color: Colors.black,
        textStyle: TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
    _processFoodData();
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
    /*debugPrint("Length: ${processedData.length}");
    processedData.forEach((data){
      debugPrint("Data: $data");
    });*/
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.primaryBgColor
      ),
      child: SfCartesianChart(
        margin: const EdgeInsets.only(right: 10),
        primaryXAxis: DateTimeAxis(
          // isVisible: false,
          interval: 1,
          intervalType: DateTimeIntervalType.months,
          dateFormat: DateFormat("MMM ''d"),
          edgeLabelPlacement: EdgeLabelPlacement.shift,
          majorGridLines: const MajorGridLines(width: 0), // No vertical grid lines
          axisLine: const AxisLine(width: 0),
          labelStyle: const TextStyle(color: Colors.white),
          labelAlignment: LabelAlignment.start, // Center the labels

        ),


        primaryYAxis: NumericAxis(
          minimum: 0,
          maximum: processedData.isNotEmpty
              ? processedData.map((e) => e.value).reduce((a, b) => a > b ? a : b) + 500
              : 2000,
          interval: 500,
          isVisible: true, // Keep axis visible but hide labels
          majorGridLines: const MajorGridLines(
            width: 0,
            dashArray: <double>[5, 5],
          ),
          labelStyle: const TextStyle(color: Colors.transparent, fontSize: 1), // Hide Y-axis labels
          axisLine: const AxisLine(width: 0), // Hide axis line
          tickPosition: TickPosition.inside, // Hide ticks
          plotBands: const <PlotBand>[
            PlotBand(
              isVisible: true,
              start: 1500,
              end: 1500,
              borderWidth: 1.5,
              dashArray: <double>[5, 5], // Dashed horizontal reference line
              borderColor: AppColors.dividerColor,
              text: '1500', // Keep plotBand text visible
              textStyle: TextStyle(color: Colors.white, fontSize: 12),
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
            color: AppColors.progressBlueColor,
            width: 2.5,
            markerSettings: const MarkerSettings(isVisible: false), // No dots
          ),
        ],
        trackballBehavior: _trackballBehavior, // Enables trackball
      ),

     /* SfCartesianChart(
        primaryXAxis: DateTimeAxis(
          dateFormat: DateFormat.MMMd(),
          majorGridLines: const MajorGridLines(width: 0),
        ),
        primaryYAxis: NumericAxis(
          minimum: 100,
          maximum: 2000,
          interval: 200,
          isVisible: false,
          majorGridLines: const MajorGridLines(
            width: 1,
            dashArray: <double>[5, 5],
          ),
          axisLabelFormatter: (AxisLabelRenderDetails details) {
            if (details.value == 24) {
              return ChartAxisLabel('-', const TextStyle(fontSize: 14));
            }
            return ChartAxisLabel(details.value.toInt().toString(), const TextStyle(fontSize: 12));
          },
        ),
        series: <CartesianSeries<FoodsModel, DateTime>>[
          LineSeries<FoodsModel, DateTime>(
            dataSource: widget.foods,
            xValueMapper: (FoodsModel data, _) => data.createdAt,
            yValueMapper: (FoodsModel data, _) => data.caloriesCount,
            color: AppColors.progressBlueColor,
            markerSettings: const MarkerSettings(isVisible: true),
          ),
        ],
        tooltipBehavior: TooltipBehavior(enable: true),
        trackballBehavior: _trackballBehavior, // Assign trackball behavior here
        *//*onTrackballPositionChanging: (TrackballArgs args) {
          if (args.chartPointInfo.chartPoint != null) {
            String yValue = args.chartPointInfo.chartPoint!.y!.toStringAsFixed(2);
            String date = DateFormat('MMM d, yyyy').format(args.chartPointInfo.chartPoint!.x);
            widget.trackedHours(date, yValue);
          }
        },*//*
      ),*/
    );
    /*return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.primaryBgColor
      ),
      padding: const EdgeInsets.all(16.0),
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: false),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 10,
                reservedSize: 22,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() < foods.length) {
                    DateTime date = foods[value.toInt()].createdAt;
                    return Text(DateFormat("MMM `dd").format(date));
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: false,
                reservedSize: 40,
                getTitlesWidget: (value, meta) {
                  return Text(value.toInt().toString());
                },
              ),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(
                showTitles: false
              )
            ),
            topTitles: const AxisTitles(
                sideTitles: SideTitles(
                    showTitles: false
                )
            ),

          ),
          borderData: FlBorderData(
            show: true,
            border: const Border.symmetric(horizontal: BorderSide(color: AppColors.dividerColor))
          ),
          minX: 0,
          maxX: foods.length.toDouble() - 1,
          minY: 0,
          maxY: caloriesLimit*1,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.progressBlueColor,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(show: false),
            ),
          ],
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              tooltipBgColor: Colors.blueAccent,
            ),
            getTouchedSpotIndicator: (LineChartBarData barData, List<int> spotIndexes) {
              return spotIndexes.map((spotIndex) {
                return TouchedSpotIndicatorData(
                  FlLine(
                    color: Colors.red, // Color of the vertical trackball line
                    strokeWidth: 2,
                  ),
                  FlDotData(show: false), // Hide the dot on the trackball line
                );
              }).toList();
            },
            touchCallback: (FlTouchEvent event, LineTouchResponse? touchResponse) {
              // Handle touch events if needed
            },
          ),
        ),
      ),
    );*/
  }
}