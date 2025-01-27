import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../models/fasting_data_model.dart';

class GraphChartWidget extends StatelessWidget {
  const GraphChartWidget({super.key, required this.fastingData});
  final List<FastingData> fastingData;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SfCartesianChart(
        primaryXAxis: const DateTimeAxis(
          // dateFormat: 'MMM yy', // Format for the x-axis labels
          intervalType: DateTimeIntervalType.months, // Adjust interval type
          majorGridLines: MajorGridLines(width: 0), // Hide grid lines
        ),
        primaryYAxis: const NumericAxis(
          interval: 1, // Adjust as needed// Adjust interval type
          majorGridLines: MajorGridLines(width: 1, color: Colors.grey), // Show grid lines
          minorGridLines: MinorGridLines(width: 0.5, color: Colors.grey, dashArray: <double>[5, 5]), //
        ),
        series: <CartesianSeries<FastingData, DateTime>>[
          LineSeries<FastingData, DateTime>(
            dataSource: fastingData,
            xValueMapper: (FastingData data, _) => data.date,
            yValueMapper: (FastingData data, _) => data.hours,
            color: Colors.blue.withOpacity(0.5), // Customize line color
            markerSettings: const MarkerSettings(isVisible: true), // Show data points
          ),
        ],
        tooltipBehavior: TooltipBehavior(enable: true), // Enable tooltips
      ),
    );
    /*return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: LineChart(
          LineChartData(
            backgroundColor: AppColors.primaryBgColor,
            gridData: FlGridData(
              show: true,
              drawHorizontalLine: true,
              horizontalInterval: 1, // Customize grid spacing
              getDrawingHorizontalLine: (value) => FlLine(
                color: Colors.grey.shade800,
                strokeWidth: 1
              ),
              drawVerticalLine: false,
            ),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      value.toInt().toString(), // Y-axis values
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    );
                  },
                  interval: 2, // Interval for the left axis
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: false,
                  reservedSize: 30,
                  getTitlesWidget: (value, meta) {
                    switch (value.toInt()) {
                      case 0:
                        return const Text(
                          'Oct \'23',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        );
                      case 30:
                        return const Text(
                          'Nov \'23',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        );
                      default:
                        return const SizedBox.shrink();
                    }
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
              )
            ),
            borderData: FlBorderData(
              show: true,
              border: Border.all(
                color: Colors.grey.shade800,
                width: 1,
              ),
            ),
            lineBarsData: [
              LineChartBarData(
                spots: [
                  const FlSpot(0, 14), // Data points
                  const FlSpot(5, 15),
                  const FlSpot(10, 16),
                  const FlSpot(15, 17),
                  const FlSpot(20, 18),
                  const FlSpot(25, 25),
                  const FlSpot(30, 20),
                ],
                isCurved: true,
                color: Colors.lightBlue,
                barWidth: 2,
                isStrokeCapRound: true,
                belowBarData: BarAreaData(show: false),
              ),
            ],
            minX: 10,
            maxX: 30,
            minY: 0,
            maxY: 35,
          ),
        ),
      ),
    );*/
  }
}