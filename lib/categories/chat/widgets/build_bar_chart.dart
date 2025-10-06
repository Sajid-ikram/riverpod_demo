import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

Widget buildBarChartWidget(Map meta) {
  final values = List<double>.from(meta['values']);
  final labels = List<String>.from(meta['labels']);

  return Container(
    margin: const EdgeInsets.only(top: 10),
    padding: const EdgeInsets.fromLTRB(10, 20, 0, 10),
    height: 200,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: BarChart(
      BarChartData(
        maxY: _getMaxY(values),
        backgroundColor: Colors.grey[200],
        barGroups: List.generate(values.length, (index) {
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: values[index],
                width: 18,
                borderRadius: BorderRadius.circular(4),
                color: Colors.blue,
              ),
            ],
          );
        }),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40, // Increased size for titles
              interval: _getYAxisInterval(values),
              getTitlesWidget: (value, _) {
                return Text(
                  value.toStringAsFixed(0),
                  style: const TextStyle(fontSize: 10, color: Colors.black),
                  overflow: TextOverflow.ellipsis, // Prevents wrapping
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) {
                final index = value.toInt();
                if (index >= 0 && index < labels.length) {
                  return Text(
                    labels[index],
                    style: const TextStyle(fontSize: 10, color: Colors.black),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
        gridData: FlGridData(show: true),
        borderData: FlBorderData(show: false),
      ),
    ),
  );
}

// Optional: Set a reasonable Y-axis interval
double _getYAxisInterval(List<double> values) {
  final max = values.reduce((a, b) => a > b ? a : b);
  final roughStep = max / 5;
  return roughStep.ceilToDouble();
}

double _getMaxY(List<double> values) {
  final max = values.reduce((a, b) => a > b ? a : b);
  return (max * 1.2).ceilToDouble(); // Add 20% headroom
}
