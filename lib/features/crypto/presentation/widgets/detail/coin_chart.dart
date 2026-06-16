import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CoinChart extends StatelessWidget {
  final List<double> prices;

  const CoinChart({super.key, required this.prices});

  @override
  Widget build(BuildContext context) {
    if (prices.isEmpty) {
      return SizedBox(
        height: 280.h(context),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final bool isUp = prices.last >= prices.first;

    final Color chartColor = isUp ? AppColors.success : AppColors.danger;

    final double minPrice = prices.reduce((a, b) => a < b ? a : b);
    final double maxPrice = prices.reduce((a, b) => a > b ? a : b);

    final double range = maxPrice - minPrice;

    final double minY = minPrice - (range * 0.25);
    final double maxY = maxPrice + (range * 0.25);

    final double interval = (maxY - minY) / 4;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w(context)),
      height: 200.h(context),
      child: LineChart(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        LineChartData(
          minX: 0,
          maxX: (prices.length - 1).toDouble(),

          minY: minY,
          maxY: maxY,

          clipData: const FlClipData.all(),

          borderData: FlBorderData(show: false),

          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: interval,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppColors.textPrimary.withValues(alpha: 0.05),
                strokeWidth: 1,
              );
            },
          ),

          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            rightTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 55,
                interval: interval,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Text(
                      _formatPrice(value),
                      style: const TextStyle(
                        color: Color(0xff94A3B8),
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                },
              ),
            ),

            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: prices.length / 4,
                reservedSize: 24,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _formatTime(value, prices.length),
                      style: const TextStyle(
                        color: Color(0xff94A3B8),
                        fontSize: 10,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              tooltipPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              getTooltipColor: (_) => const Color(0xff1E293B),
              getTooltipItems: (spots) {
                return spots.map((spot) {
                  return LineTooltipItem(
                    '\$${spot.y.toStringAsFixed(2)}',
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList();
              },
            ),
          ),

          lineBarsData: [
            LineChartBarData(
              spots: prices.asMap().entries.map((e) {
                return FlSpot(e.key.toDouble(), e.value);
              }).toList(),

              isCurved: true,
              curveSmoothness: 0.25,

              color: chartColor,

              barWidth: 3.5,

              isStrokeCapRound: true,

              shadow: Shadow(
                color: chartColor.withValues(alpha: 0.4),
                blurRadius: 12,
              ),

              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  if (index == prices.length - 1) {
                    return FlDotCirclePainter(
                      radius: 7,
                      color: chartColor,
                      strokeWidth: 4,
                      strokeColor: const Color(0xff0F172A),
                    );
                  }

                  return FlDotCirclePainter(
                    radius: 0,
                    color: Colors.transparent,
                  );
                },
              ),

              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    chartColor.withValues(alpha: 0.35),
                    chartColor.withValues(alpha: 0.18),
                    chartColor.withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _formatPrice(double value) {
    if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(1)}M';
    }

    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    }

    if (value >= 1) {
      return value.toStringAsFixed(2);
    }

    return value.toStringAsFixed(4);
  }

  static String _formatTime(double value, int length) {
    final int step = length ~/ 4;

    if (value.toInt() == 0) {
      return '00:00';
    }

    if (value.toInt() == step) {
      return '06:00';
    }

    if (value.toInt() == step * 2) {
      return '12:00';
    }

    if (value.toInt() == step * 3) {
      return '18:00';
    }

    return '';
  }
}
