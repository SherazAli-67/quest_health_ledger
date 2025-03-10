import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:quest_health_ledger/src/bloc_cubit/food_ledger_tab_change/food_ledger_tab_change_bloc.dart';
import 'package:quest_health_ledger/src/helpers/filter_graph_data_helper.dart';
import 'package:quest_health_ledger/src/models/weight_model.dart';
import 'package:quest_health_ledger/src/providers/weight_provider.dart';
import 'package:quest_health_ledger/src/res/app_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../providers/theme_service_provider.dart';
import '../../res/app_text_styles.dart';

class WeightGraphPage extends StatefulWidget{
  const WeightGraphPage({super.key});

  @override
  State<WeightGraphPage> createState() => _WeightGraphPageState();
}

class _WeightGraphPageState extends State<WeightGraphPage> {

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeServiceProvider>(context);
    Color bgColor = themeProvider.isDarkTheme ?  AppColors.primaryBgColor : AppColors.primaryBgColorWhite;
    Color personalityColor = themeProvider.personalityColorHex;
    Color textIconColor = themeProvider.isDarkTheme ? Colors.white : Colors.black;
    final weightProvider = Provider.of<WeightProvider>(context);
    return BlocBuilder<FoodLedgerTabChangeBloc, FoodLedgerTabChangeState>(builder: (ctx, state){
      return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: bgColor
          ),
          child: LineChartSample(
            weightLedgers: getFilteredData(weightProvider.weightConsumed, state.tabIndex),
            weightGoal: weightProvider.weightGoal,
            personalityColor: personalityColor,
            primaryBgColor: bgColor,
            textIconColor: textIconColor
          ));
    });
  }

  List<WeightModel> getFilteredData(List<WeightModel> weightLedgers,int tabIndex){
    if(tabIndex == 3){
      return FilterGraphDataHelper.filterWeightByYear(weightLedgers);
    }else if(tabIndex == 4){
      return FilterGraphDataHelper.filterWeightByMonth(weightLedgers);
    }else if(tabIndex == 5){
      return FilterGraphDataHelper.filterWeightByWeek(weightLedgers);
    }else{
      return weightLedgers;
    }
  }
}

class LineChartSample extends StatefulWidget {
  final List<WeightModel> weightLedgers;
  final int weightGoal;
  final Color personalityColor;
  final Color primaryBgColor;
  final Color textIconColor;
  const LineChartSample(
      {super.key,
        required this.weightLedgers,
        required this.weightGoal,
        required this.personalityColor,
        required this.primaryBgColor,
        required this.textIconColor
      });

  @override
  State<LineChartSample> createState() => _LineChartSampleState();
}
class _LineChartSampleState extends State<LineChartSample> {
  late TrackballBehavior _trackballBehavior;

  String? selectedDate;
  int? selectedWeight;
  @override
  void initState() {
    super.initState();
    _trackballBehavior = TrackballBehavior(
      enable: true,
      activationMode: ActivationMode.longPress,
      tooltipAlignment: ChartAlignment.center,
      lineWidth: 1.5,
      lineColor: widget.textIconColor,
      lineDashArray: const [8, 8], // Dotted trackball line
      tooltipDisplayMode: TrackballDisplayMode.floatAllPoints,
      tooltipSettings:  InteractiveTooltip(
        enable: false,
        color: Colors.black,
        textStyle: TextStyle(color: widget.textIconColor, fontSize: 12),
      ),
    );
    if(widget.weightLedgers.isNotEmpty){
      selectedDate = DateFormat('MMMM d, yyyy').format(widget.weightLedgers[widget.weightLedgers.length-1].dateTime);
      selectedWeight = widget.weightLedgers[widget.weightLedgers.length-1].weight;
    }

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (selectedDate != null && selectedWeight != null)
          Padding(padding: const EdgeInsets.only(bottom: 10), child:  Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(selectedDate!, textAlign: TextAlign.center, style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
              const SizedBox(
                width: 10,
              ),
               CircleAvatar(
                radius: 3,
                backgroundColor: widget.textIconColor,
              ),
              const SizedBox(
                width: 10,
              ),
              Text('$selectedWeight Cal', textAlign: TextAlign.center,  style: AppTextStyles.headingTextStyle.copyWith(fontSize: 22),),
            ],
          ),),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: widget.primaryBgColor,
            ),
            child: SfCartesianChart(
              margin: const EdgeInsets.only(right: 10),
              primaryXAxis: DateTimeAxis(
                dateFormat: DateFormat.MMMd(),
                majorGridLines: const MajorGridLines(width: 0),
                intervalType: DateTimeIntervalType.months,
                maximumLabels: 2, // Restricts to only two labels
                desiredIntervals: 1, // Forces only one interval

                minimum: widget.weightLedgers.isNotEmpty ? widget.weightLedgers.first.dateTime : null,
                maximum: widget.weightLedgers.isNotEmpty ? widget.weightLedgers.last.dateTime : null,

                labelIntersectAction: AxisLabelIntersectAction.hide,
                edgeLabelPlacement: EdgeLabelPlacement.shift,
              ),
              primaryYAxis: NumericAxis(
                minimum: 0,
                maximum: widget.weightLedgers.isNotEmpty
                    ? widget.weightLedgers.map((e) => e.weight).reduce((a, b) => a > b ? a : b) + 100
                    : 1000,
                interval: 100,
                isVisible: true,
                majorGridLines: const MajorGridLines(width: 0, dashArray: <double>[5, 5]),
                labelStyle: const TextStyle(color: Colors.transparent, fontSize: 1),
                axisLine: const AxisLine(width: 0),
                tickPosition: TickPosition.inside,
                plotBands:  <PlotBand>[
                  PlotBand(
                    isVisible: true,
                    start: widget.weightGoal,
                    end: widget.weightGoal,
                    borderWidth: 1.5,
                    dashArray: const <double>[4, 4],
                    borderColor: AppColors.dividerColor,
                    text: widget.weightGoal.toString(),
                    textStyle:  TextStyle(color: widget.textIconColor, fontSize: 12),
                    verticalTextAlignment: TextAnchor.start,
                    horizontalTextAlignment: TextAnchor.start,
                  ),
                ],
              ),
             /* primaryYAxis: NumericAxis(
                minimum: 0,
                maximum:widget.weightLedgers.isNotEmpty
                    ? widget.weightLedgers.map((e) => e.weight).reduce((a, b) => a > b ? a : b) + 10
                    : 1000,
                interval: 50,
                isVisible: false,
                majorGridLines: const MajorGridLines(width: 0, dashArray: <double>[5, 5]),
                axisLine: const AxisLine(width: 0),
                tickPosition: TickPosition.inside,
                plotBands:  <PlotBand>[
                  PlotBand(
                    isVisible: true,
                    start: widget.weightGoal,
                    end: widget.weightGoal,
                    borderWidth: 1.5,
                    dashArray: const <double>[5, 5],
                    borderColor: AppColors.dividerColor,
                    text: widget.weightGoal.toString(),
                    textStyle: const TextStyle(color: Colors.white, fontSize: 12),
                    verticalTextAlignment: TextAnchor.start,
                    horizontalTextAlignment: TextAnchor.start,
                  ),
                ],
              ),*/
              series: <CartesianSeries<WeightModel, DateTime>>[
                LineSeries<WeightModel, DateTime>(
                  dataSource: widget.weightLedgers,
                  xValueMapper: (WeightModel data, _) => data.dateTime,
                  yValueMapper: (WeightModel data, _) => data.weight,
                  color: widget.personalityColor,
                  width: 2.5,
                  markerSettings: const MarkerSettings(isVisible: true, shape: DataMarkerType.circle),
                ),
              ],
              trackballBehavior: _trackballBehavior,
              onTrackballPositionChanging: (TrackballArgs args) {
                if (args.chartPointInfo.chartPoint != null &&
                    args.chartPointInfo.chartPoint!.y != null &&
                    args.chartPointInfo.chartPoint!.x != null) {
                  int caloriesCount = args.chartPointInfo.chartPoint!.y!.ceil();
                  String date = DateFormat('MMM d, yyyy').format(args.chartPointInfo.chartPoint!.x);

                  if (selectedDate != date || selectedWeight != caloriesCount) {
                    setState(() {
                      selectedDate = date;
                      selectedWeight = caloriesCount;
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
}