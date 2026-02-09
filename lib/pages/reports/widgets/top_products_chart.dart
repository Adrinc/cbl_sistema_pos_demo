import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Bar Chart que muestra los Top 10 productos más vendidos
class TopProductsChart extends StatelessWidget {
  const TopProductsChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.watch<SalesHistoryProvider>();
    
    // Agrupar productos por ingresos
    final Map<String, double> productRevenue = {};
    for (final sale in salesHistoryProvider.sales) {
      for (final item in sale.items) {
        final productName = item.product.name;
        productRevenue[productName] = (productRevenue[productName] ?? 0.0) + item.subtotal;
      }
    }
    
    if (productRevenue.isEmpty) {
      return _buildEmptyState(theme);
    }
    
    // Ordenar y tomar top 10
    final sorted = productRevenue.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    final top10 = sorted.take(10).toList();
    
    // Calcular max para el eje X
    final maxValue = top10.first.value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Text(
            'Top 10 Productos Más Vendidos',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme.textPrimary,
            ),
          ),
        ),
        
        // Chart
        SizedBox(
          height: top10.length * 60.0,
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: maxValue * 1.2,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final product = top10[groupIndex];
                      return BarTooltipItem(
                        '${_truncateText(product.key, 20)}\n${moneyFormat(product.value)}',
                        TextStyle(
                          color: theme.surface,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 140,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= top10.length) {
                          return const SizedBox();
                        }
                        
                        final product = top10[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            _truncateText(product.key, 20),
                            style: TextStyle(
                              color: theme.textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.right,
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
                      getTitlesWidget: (value, meta) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            '\$${(value / 1000).toStringAsFixed(0)}K',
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
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: maxValue / 5,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: theme.border,
                      strokeWidth: 1,
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border(
                    bottom: BorderSide(color: theme.border, width: 1),
                    left: BorderSide(color: theme.border, width: 1),
                  ),
                ),
                barGroups: List.generate(top10.length, (index) {
                  final product = top10[index];
                  
                  // Gradient color based on position
                  final colors = [
                    theme.success,
                    theme.primary,
                    theme.accent,
                    theme.secondary,
                    theme.warning,
                  ];
                  final color = colors[index % colors.length];
                  
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: product.value,
                        color: color,
                        width: 20,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(6),
                          bottomRight: Radius.circular(6),
                        ),
                      ),
                    ],
                  );
                }),
              ),
              swapAnimationDuration: const Duration(milliseconds: 300),
            ),
          ),
        ),
      ],
    );
  }

  String _truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength - 3)}...';
  }

  Widget _buildEmptyState(AppThemeExtension theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bar_chart,
              size: 64,
              color: theme.textDisabled,
            ),
            const SizedBox(height: 16),
            Text(
              'No hay datos disponibles',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: theme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
