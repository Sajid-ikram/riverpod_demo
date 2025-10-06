import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

Widget buildPieChartWidget(Map meta, BuildContext context) {
  final values = List<double>.from(meta['values']);
  final labels = List<String>.from(meta['labels']);
  final total = values.fold(0.0, (a, b) => a + b);

  return Container(
    margin: const EdgeInsets.only(top: 10),
    padding: const EdgeInsets.all(10),
    height: 250,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: PieChart(
      PieChartData(
        sections: List.generate(values.length, (index) {
          final value = values[index];
          final label = labels[index];
          final percentage = (value / total) * 100;

          return PieChartSectionData(
            value: value,
            color: _getColor(index),
            radius: 110,
            title: '$label\n${percentage.toStringAsFixed(1)}%',
            titleStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
            titlePositionPercentageOffset:
                0.55, // Controls label distance from center
          );
        }),
        sectionsSpace: 0,
        centerSpaceRadius: 0,
      ),
    ),
  );
}

Color _getColor(int index) {
  const colors = [
    Colors.blue,
    Colors.redAccent,
    Colors.lightGreen,
    Colors.orangeAccent,
    Colors.purple,
    Colors.cyan,
    Colors.teal,
    Colors.amber,
  ];
  return colors[index % colors.length];
}
