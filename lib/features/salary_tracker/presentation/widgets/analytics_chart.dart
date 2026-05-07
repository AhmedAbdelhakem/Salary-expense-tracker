import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_theme.dart';

class AnalyticsChart extends StatelessWidget {
  final Map<int, double> dailyData;
  final String currencySymbol;

  const AnalyticsChart({
    super.key,
    required this.dailyData,
    required this.currencySymbol,
  });

  @override
  Widget build(BuildContext context) {
    // Find the max value to scale the chart appropriately
    double maxY = 0;
    for (final value in dailyData.values) {
      if (value > maxY) maxY = value;
    }

    // Add some padding to the top of the chart
    maxY = maxY > 0 ? maxY * 1.2 : 100;

    return AspectRatio(
      aspectRatio: 1.5,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxY,
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              tooltipBgColor: AppTheme.primaryColor,
              tooltipRoundedRadius: 10,
              tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  '$currencySymbol${rod.toY.round()}',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final style = TextStyle(
                    color: AppTheme.textSecondaryColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  );
                  String text;
                  switch (value.toInt()) {
                    case 1: text = 'Mon'; break;
                    case 2: text = 'Tue'; break;
                    case 3: text = 'Wed'; break;
                    case 4: text = 'Thu'; break;
                    case 5: text = 'Fri'; break;
                    case 6: text = 'Sat'; break;
                    case 7: text = 'Sun'; break;
                    default: text = ''; break;
                  }
                  return SideTitleWidget(
                    axisSide: meta.axisSide,
                    child: Text(text, style: style),
                  );
                },
              ),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: maxY / 4,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppTheme.dividerColor.withValues(alpha: 0.5),
                strokeWidth: 1,
                dashArray: [5, 5],
              );
            },
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            for (int i = 1; i <= 7; i++)
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: dailyData[i] ?? 0.0,
                    color: AppTheme.accentColor,
                    width: 14,
                    borderRadius: BorderRadius.circular(6),
                    backDrawRodData: BackgroundBarChartRodData(
                      show: true,
                      toY: maxY,
                      color: AppTheme.dividerColor.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
