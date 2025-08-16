import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class WorkerDashboardCharts extends StatelessWidget {
  const WorkerDashboardCharts({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Pie Chart: Jobs Completed
        SizedBox(
          width: 120,
          height: 120,
          child: PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(
                  color: const Color(0xFF547DCD),
                  value: 8,
                  title: '8',
                  radius: 40,
                  titleStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                PieChartSectionData(
                  color: Colors.grey[300],
                  value: 2,
                  title: '',
                  radius: 30,
                ),
              ],
              sectionsSpace: 0,
              centerSpaceRadius: 24,
            ),
          ),
        ),
        // Bar Chart: Earnings
        SizedBox(
          width: 160,
          height: 120,
          child: BarChart(
            BarChartData(
              barGroups: [
                BarChartGroupData(x: 0, barRods: [
                  BarChartRodData(toY: 15000, color: const Color(0xFF00AF9A), width: 24),
                ]),
              ],
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) => const Text('Earnings'),
                  ),
                ),
              ),
              borderData: FlBorderData(show: false),
              gridData: FlGridData(show: false),
              barTouchData: BarTouchData(enabled: false),
            ),
          ),
        ),
      ],
    );
  }
}
