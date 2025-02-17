import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class FastingGraphChartWidget extends StatefulWidget {
  const FastingGraphChartWidget({super.key, required this.fastingData, required this.trackedHours});
  final List<FastModel> fastingData;
  final Function(String date, String hours) trackedHours;

  @override
  State<FastingGraphChartWidget> createState() => _FastingGraphChartWidgetState();
}

class _FastingGraphChartWidgetState extends State<FastingGraphChartWidget> {
  late TrackballBehavior _trackballBehavior;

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
  }

  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      primaryXAxis: DateTimeAxis(
        dateFormat: DateFormat.MMMd(),
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        minimum: 0,
        maximum: 24,
        interval: 1,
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
      series: <CartesianSeries<FastModel, DateTime>>[
        LineSeries<FastModel, DateTime>(
          dataSource: widget.fastingData,
          xValueMapper: (FastModel data, _) => data.endDateTime,
          yValueMapper: (FastModel data, _) => data.endDateTime.difference(data.startDateTime).inHours +
              ((data.endDateTime.difference(data.startDateTime).inMinutes % 60) / 60),
          color: AppColors.progressBlueColor,
          markerSettings: const MarkerSettings(isVisible: true),
        ),
      ],
      tooltipBehavior: TooltipBehavior(enable: true),
      trackballBehavior: _trackballBehavior, // Assign trackball behavior here
      onTrackballPositionChanging: (TrackballArgs args) {
        if (args.chartPointInfo.chartPoint != null) {
         String yValue = args.chartPointInfo.chartPoint!.y!.toStringAsFixed(2);
          String date = DateFormat('MMM d, yyyy').format(args.chartPointInfo.chartPoint!.x);
          widget.trackedHours(date, yValue);
        }
      },
    );
  }
}