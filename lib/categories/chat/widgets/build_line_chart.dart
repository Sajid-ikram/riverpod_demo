import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

Widget buildLineChartWidget(Map meta, BuildContext context) {
  final values = List<double>.from(meta['values']);
  final labels = List<String>.from(meta['labels']);

  final double maxY = _getNextRoundedValue(values.reduce((a, b) => a > b ? a : b)); // Get the next rounded value
  final double minY = 0; // Start from 0

  return Container(
    margin: const EdgeInsets.only(top: 10),
    padding: const EdgeInsets.all(10),
    height: 250,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: LineChart(
      LineChartData(
        gridData: FlGridData(show: true),
        minY: minY, // Set the minimum Y value
        maxY: maxY, // Set the maximum Y value
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: maxY / 5, // Divide the Y-axis into 5 intervals for consistency
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toStringAsFixed(0),
                  style: const TextStyle(fontSize: 10, color: Colors.black54),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 38,
              interval: 1, // Ensures labels are placed at integer indices
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= labels.length) return const SizedBox.shrink();
                return Text(
                  labels[index],
                  style: const TextStyle(fontSize: 10, color: Colors.black54),
                );
              },
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(
          show: true,
          border: const Border(
            left: BorderSide(color: Colors.black54),
            bottom: BorderSide(color: Colors.black54),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: List.generate(
              values.length,
                  (index) => FlSpot(index.toDouble(), values[index]),
            ),
            isCurved: false, // Straight line
            barWidth: 2,
            color: Colors.deepOrange, // Line color set to orange
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                radius: 2.5, // Smaller dot size
                color: Colors.deepOrange,
              ),
            ),
            belowBarData: BarAreaData(show: false),
          ),
        ],
      ),
    ),
  );
}

// Function to get the next rounded value above the max value
double _getNextRoundedValue(double value) {
  final int roundingFactor = 10000; // Round to the nearest 10,000
  return (value / roundingFactor).ceil() * roundingFactor.toDouble();
}
