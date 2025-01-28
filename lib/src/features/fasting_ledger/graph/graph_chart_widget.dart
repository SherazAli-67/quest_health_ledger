import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class GraphChartWidget extends StatelessWidget {
  const GraphChartWidget({super.key, required this.fastingData});
  final List<FastModel> fastingData;
  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      primaryXAxis:  DateTimeAxis(
        dateFormat: DateFormat.MMMd(),
      ),
      primaryYAxis: const NumericAxis(
        minimum: 0,
        maximum: 23,
        interval: 1,
      ),
      series: <CartesianSeries<FastModel, DateTime>>[
        LineSeries<FastModel, DateTime>(
          dataSource: fastingData,
          xValueMapper: (FastModel data, _) => data.endDateTime,
          yValueMapper: (FastModel data, _) => data.startDateTime.hour,
          color: AppColors.progressBlueColor, // Customize line color
          markerSettings: const MarkerSettings(isVisible: true), // Show data points
        ),
      ],
      tooltipBehavior: TooltipBehavior(enable: true), // Enable tooltips
    );
  }
}