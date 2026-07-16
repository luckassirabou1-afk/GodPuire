import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../models/donation_stats_model.dart';
import '../theme/app_colors.dart';

class DonationEvolutionChart extends StatelessWidget {
  final List<DonationStatsPoint> points;

  const DonationEvolutionChart({super.key, required this.points});

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return const SizedBox(
        height: 180,
        child: Center(
          child: Text('Pas encore de données à afficher.',
              style: TextStyle(color: AppColors.textSecondary)),
        ),
      );
    }

    final maxY = points.map((p) => p.amount).reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: maxY == 0 ? 1000 : maxY * 1.2,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            leftTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= points.length)
                    return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(points[index].label,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textSecondary)),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: [
                for (int i = 0; i < points.length; i++)
                  FlSpot(i.toDouble(), points[i].amount),
              ],
              isCurved: true,
              color: AppColors.brandGreen,
              barWidth: 3,
              dotData: const FlDotData(show: true),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.brandGreen.withOpacity(0.12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
