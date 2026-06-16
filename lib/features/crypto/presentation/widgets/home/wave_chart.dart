import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CryptoChart extends StatelessWidget {
  final List<double> prices;
  final bool isPositive;

  const CryptoChart({
    super.key,
    required this.prices,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    if (prices.isEmpty) return const SizedBox();

    final spots = prices.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value);
    }).toList();

    final color = isPositive
        ? const Color(0xff00C853)
        : const Color(0xffFF3D57);

    return LineChart(
      LineChartData(
        minX: 0,
        maxX: prices.length.toDouble() - 1,
        minY: prices.reduce((a, b) => a < b ? a : b),
        maxY: prices.reduce((a, b) => a > b ? a : b),

        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),

        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: color,
            barWidth: 2.5,
            dotData: const FlDotData(show: false),

            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [color.withValues(alpha: 0.25), Colors.transparent],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
