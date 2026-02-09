import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Pie Chart que muestra ventas por categoría
class SalesByCategoryChart extends StatelessWidget {
  const SalesByCategoryChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.watch<SalesHistoryProvider>();
    
    // Agrupar ventas por categoría
    final Map<String, double> categoryRevenue = {};
    for (final sale in salesHistoryProvider.sales) {
      for (final item in sale.items) {
        final category = item.product.category;
        categoryRevenue[category] = (categoryRevenue[category] ?? 0.0) + item.subtotal;
      }
    }
    
    if (categoryRevenue.isEmpty) {
      return _buildEmptyState(theme);
    }
    
    // Ordenar por ingresos
    final sorted = categoryRevenue.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    
    // Calcular total para porcentajes
    final total = sorted.fold<double>(0.0, (sum, entry) => sum + entry.value);
    
    // Colores para cada categoría
    final colors = [
      theme.primary,
      theme.success,
      theme.accent,
      theme.warning,
      theme.secondary,
      theme.error,
      const Color(0xFF8B5CF6), // Purple
      const Color(0xFFEC4899), // Pink
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Text(
            'Ventas por Categoría',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: theme.textPrimary,
            ),
          ),
        ),
        
        // Chart + Legend
        LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 768;
            
            return isMobile
                ? _buildMobileLayout(sorted, total, colors, theme)
                : _buildDesktopLayout(sorted, total, colors, theme);
          },
        ),
      ],
    );
  }

  Widget _buildMobileLayout(
    List<MapEntry<String, double>> sorted,
    double total,
    List<Color> colors,
    AppThemeExtension theme,
  ) {
    return Column(
      children: [
        // Pie Chart
        SizedBox(
          height: 250,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 60,
              sections: _buildPieSections(sorted, total, colors),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Legend
        _buildLegend(sorted, total, colors, theme),
      ],
    );
  }

  Widget _buildDesktopLayout(
    List<MapEntry<String, double>> sorted,
    double total,
    List<Color> colors,
    AppThemeExtension theme,
  ) {
    return Row(
      children: [
        // Pie Chart
        Expanded(
          flex: 2,
          child: SizedBox(
            height: 320,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 80,
                sections: _buildPieSections(sorted, total, colors),
              ),
            ),
          ),
        ),
        
        const SizedBox(width: 40),
        
        // Legend
        Expanded(
          flex: 1,
          child: _buildLegend(sorted, total, colors, theme),
        ),
      ],
    );
  }

  List<PieChartSectionData> _buildPieSections(
    List<MapEntry<String, double>> sorted,
    double total,
    List<Color> colors,
  ) {
    return List.generate(sorted.length, (index) {
      final entry = sorted[index];
      final percentage = (entry.value / total * 100);
      final color = colors[index % colors.length];
      
      return PieChartSectionData(
        value: entry.value,
        title: '${percentage.toStringAsFixed(1)}%',
        color: color,
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    });
  }

  Widget _buildLegend(
    List<MapEntry<String, double>> sorted,
    double total,
    List<Color> colors,
    AppThemeExtension theme,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(sorted.length, (index) {
        final entry = sorted[index];
        final percentage = (entry.value / total * 100);
        final color = colors[index % colors.length];
        
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              // Color indicator
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              
              const SizedBox(width: 8),
              
              // Category name + percentage
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.key,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.textPrimary,
                      ),
                    ),
                    Text(
                      '${moneyFormat(entry.value)} (${percentage.toStringAsFixed(1)}%)',
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildEmptyState(AppThemeExtension theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.pie_chart_outline,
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
