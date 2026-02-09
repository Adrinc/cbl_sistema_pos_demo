import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Line Chart que muestra ventas diarias de los últimos 30 días
class DailySalesChart extends StatelessWidget {
  const DailySalesChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.watch<SalesHistoryProvider>();
    
    // Fecha actual (8 febrero 2026)
    final today = DateTime(2026, 2, 8);
    
    // Generar últimos 30 días
    final Map<String, double> dailyRevenue = {};
    for (int i = 29; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final key = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      dailyRevenue[key] = 0.0;
    }
    
    // Agrupar ventas por día
    for (final sale in salesHistoryProvider.sales) {
      final key = '${sale.date.year}-${sale.date.month.toString().padLeft(2, '0')}-${sale.date.day.toString().padLeft(2, '0')}';
      if (dailyRevenue.containsKey(key)) {
        dailyRevenue[key] = (dailyRevenue[key] ?? 0.0) + sale.total;
      }
    }
    
    // Convertir a lista de spots
    final spots = <FlSpot>[];
    final labels = dailyRevenue.keys.toList();
    for (int i = 0; i < labels.length; i++) {
      spots.add(FlSpot(i.toDouble(), dailyRevenue[labels[i]]!));
    }
    
    // Calcular max para el eje Y
    final maxY = dailyRevenue.values.fold<double>(0.0, (max, value) => value > max ? value : max);
    final yInterval = maxY > 0 ? (maxY / 5).ceilToDouble().toDouble() : 100.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Text(
            'Ventas Diarias (Últimos 30 Días)',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme.textPrimary,
            ),
          ),
        ),
        
        // Chart
        SizedBox(
          height: 300,
          child: Padding(
            padding: const EdgeInsets.only(right: 16, top: 8),
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: yInterval.toDouble(),
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: theme.border,
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 60,
                      interval: yInterval.toDouble(),
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '\$${(value / 1000).toStringAsFixed(0)}K',
                          style: TextStyle(
                            color: theme.textSecondary,
                            fontSize: 11,
                          ),
                        );
                      },
                    ),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 32,
                      interval: 5,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= labels.length) return const SizedBox();
                        
                        // Mostrar solo cada 5 días
                        if (index % 5 != 0 && index != labels.length - 1) {
                          return const SizedBox();
                        }
                        
                        final date = DateTime.parse(labels[index]);
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '${date.day}/${date.month}',
                            style: TextStyle(
                              color: theme.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(color: theme.border, width: 1),
                    left: BorderSide(color: theme.border, width: 1),
                  ),
                ),
                minX: 0,
                maxX: (labels.length - 1).toDouble(),
                minY: 0,
                maxY: maxY > 0 ? maxY * 1.2 : 1000,
                lineBarsData: [
                  LineChartBarData(
                    spots: spots,
                    isCurved: true,
                    color: theme.primary,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 4,
                          color: theme.surface,
                          strokeWidth: 2,
                          strokeColor: theme.primary,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: theme.primary.withOpacity(0.1),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  enabled: true,
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        final index = spot.x.toInt();
                        if (index < 0 || index >= labels.length) return null;
                        
                        final date = DateTime.parse(labels[index]);
                        return LineTooltipItem(
                          '${date.day}/${date.month}/${date.year}\n${moneyFormat(spot.y)}',
                          TextStyle(
                            color: theme.surface,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        );
                      }).toList();
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
