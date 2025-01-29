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
      primaryXAxis: DateTimeAxis(
        dateFormat: DateFormat.MMMd(),
        majorGridLines: const MajorGridLines(width: 0), // Disable vertical grid lines
      ),
      primaryYAxis: NumericAxis(
        minimum: 1,
        maximum: 24,
        interval: 1,
        majorGridLines: const MajorGridLines(
          width: 1,
          dashArray: <double>[5, 5], // Dotted lines for horizontal grid lines
        ),
        axisLabelFormatter: (AxisLabelRenderDetails details) {
          if (details.value == 24) {
            return ChartAxisLabel('-', const TextStyle(fontSize: 14)); // Custom label for the last item
          }
          return ChartAxisLabel(details.value.toInt().toString(), const TextStyle(fontSize: 12)); // Default label for other items
        },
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