import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/models/fast_model.dart';
import 'package:quest_health_ledger/src/providers/theme_service_provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../res/app_colors.dart';
import '../../../res/app_text_styles.dart';


class FastingGraphChartWidget extends StatefulWidget {
  const FastingGraphChartWidget({super.key, required this.fastingData, required this.isDarkTheme});
  final List<FastModel> fastingData;
  final bool isDarkTheme;

  @override
  State<FastingGraphChartWidget> createState() => _FastingGraphChartWidgetState();
}

class _FastingGraphChartWidgetState extends State<FastingGraphChartWidget> {
  late TrackballBehavior _trackballBehavior;

  String? selectedDate;
  String? selectedHours;
  @override
  void initState() {
    super.initState();
    _trackballBehavior = TrackballBehavior(
      enable: true,
      activationMode: ActivationMode.singleTap,
      tooltipAlignment: ChartAlignment.center,
      lineWidth: 1.5,
      lineColor: widget.isDarkTheme ? Colors.white : Colors.black,
      lineDashArray: const [8, 8], // Dotted trackball line
      tooltipDisplayMode: TrackballDisplayMode.floatAllPoints,
      tooltipSettings:  InteractiveTooltip(
        enable: false,
        color: Colors.purple,
        textStyle: TextStyle(color: widget.isDarkTheme ? Colors.white : Colors.black, fontSize: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    Color personalityColor = themeProvider.personalityColorHex;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          (selectedHours != null && selectedDate != null) ?
          _buildSelectedDateWidget(hours: selectedHours!, date: selectedDate!) : _buildLastFastItem(),
          Expanded(
            child: SfCartesianChart(
              backgroundColor: themeProvider.isDarkTheme ? AppColors.primaryBgColor : AppColors.primaryBgColorWhite,
              margin: const EdgeInsets.only(right: 10),

              primaryXAxis: DateTimeAxis(
                dateFormat: DateFormat.MMMd(),
                majorGridLines: const MajorGridLines(width: 0),
                intervalType: DateTimeIntervalType.months,
                maximumLabels: 2, // Restricts to only two labels
                desiredIntervals: 1, // Forces only one interval

                minimum: widget.fastingData.isNotEmpty ? widget.fastingData.first.endDateTime : null,
                maximum: widget.fastingData.isNotEmpty ? widget.fastingData.last.endDateTime : null,

                labelIntersectAction: AxisLabelIntersectAction.hide,
                edgeLabelPlacement: EdgeLabelPlacement.shift,
              ),
              primaryYAxis:  NumericAxis(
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
                plotBands:   <PlotBand>[
                  PlotBand(
                    color: Colors.transparent,
                    isVisible: true,
                    // start: widget.weightGoal,
                    // end: widget.weightGoal,
                    borderWidth: 1.5,
                    dashArray: const <double>[4, 4],
                    borderColor: themeProvider.isDarkTheme ? AppColors.dividerColor : AppColors.dividerColorWhite,
                    // text: widget.weightGoal.toString(),
                    textStyle: TextStyle(color: themeProvider.isDarkTheme ? Colors.white : Colors.black, fontSize: 12),
                    verticalTextAlignment: TextAnchor.start,
                    horizontalTextAlignment: TextAnchor.start,
                  ),
                ],
              ),
              series: <CartesianSeries<FastModel, DateTime>>[
                LineSeries<FastModel, DateTime>(
                  dataSource: widget.fastingData,
                  xValueMapper: (FastModel data, _) => data.endDateTime,
                  yValueMapper: (FastModel data, _) => data.endDateTime.difference(data.startDateTime).inHours +
                      ((data.endDateTime.difference(data.startDateTime).inMinutes % 60) / 60),
                  color: personalityColor,
                  markerSettings: const MarkerSettings(isVisible: true),
                ),
              ],
              trackballBehavior: _trackballBehavior,
              onTrackballPositionChanging: (TrackballArgs args) {
                if (args.chartPointInfo.chartPoint != null &&
                    args.chartPointInfo.chartPoint!.y != null &&
                    args.chartPointInfo.chartPoint!.x != null) {
                  String caloriesCount = args.chartPointInfo.chartPoint!.y!.toStringAsFixed(2);
                  String date = DateFormat('MMM d, yyyy').format(args.chartPointInfo.chartPoint!.x);

                  if (selectedDate != date || selectedHours != caloriesCount) {
                    setState(() {
                      selectedDate = date;
                      selectedHours = caloriesCount;
                    });
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Row _buildSelectedDateWidget({required String date , required String hours}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(date, textAlign: TextAlign.center, style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
        const SizedBox(
          width: 10,
        ),
        CircleAvatar(
          radius: 3,
          backgroundColor: widget.isDarkTheme ? Colors.white : Colors.black,
        ),
        const SizedBox(
          width: 10,
        ),
        Text(
          '$hours Hrs',
          textAlign: TextAlign.center,
          style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),
        ),
      ],
    );
  }

  _buildLastFastItem() {

    if(widget.fastingData.isNotEmpty){
      FastModel data = widget.fastingData.last;
      double lastAddedHours = data.endDateTime
          .difference(data.startDateTime)
          .inHours + ((data.endDateTime
          .difference(data.startDateTime)
          .inMinutes % 60) / 60);
      String lastAddedDate = DateFormat('MMM d, yyyy').format(data.endDateTime);

      return _buildSelectedDateWidget(date: lastAddedDate, hours: lastAddedHours.toStringAsFixed(2));

    }else{
      return const SizedBox();
    }
  }
}