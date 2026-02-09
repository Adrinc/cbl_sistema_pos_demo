import 'package:flutter/material.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/pages/reports/widgets/kpi_cards.dart';
import 'package:lector_codigos_barra_demo/pages/reports/widgets/sales_by_category_chart.dart';
import 'package:lector_codigos_barra_demo/pages/reports/widgets/daily_sales_chart.dart';
import 'package:lector_codigos_barra_demo/pages/reports/widgets/top_products_chart.dart';

/// Página de Reportes y Estadísticas
/// Muestra analytics con FL Chart (KPIs, Pie, Line, Bar charts)
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < mobileSize;

    return Scaffold(
      backgroundColor: theme.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Title
            Text(
              'Reportes y Estadísticas',
              style: TextStyle(
                fontSize: isMobile ? 24 : 28,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),
            
            const SizedBox(height: 8),
            
            Text(
              'Análisis de ventas, productos y tendencias',
              style: TextStyle(
                fontSize: 14,
                color: theme.textSecondary,
              ),
            ),
            
            const SizedBox(height: 24),
            
            // KPI Cards
            const KpiCards(),
            
            const SizedBox(height: 32),
            
            // Charts Section
            if (isMobile) ...[
              // Mobile: Stacked layout
              _buildChartCard(
                theme: theme,
                child: const DailySalesChart(),
              ),
              
              const SizedBox(height: 24),
              
              _buildChartCard(
                theme: theme,
                child: const SalesByCategoryChart(),
              ),
              
              const SizedBox(height: 24),
              
              _buildChartCard(
                theme: theme,
                child: const TopProductsChart(),
              ),
            ] else ...[
              // Desktop: Grid layout
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left column: Daily Sales Chart
                  Expanded(
                    flex: 2,
                    child: _buildChartCard(
                      theme: theme,
                      child: const DailySalesChart(),
                    ),
                  ),
                  
                  const SizedBox(width: 24),
                  
                  // Right column: Sales by Category
                  Expanded(
                    flex: 1,
                    child: _buildChartCard(
                      theme: theme,
                      child: const SalesByCategoryChart(),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Full width: Top Products
              _buildChartCard(
                theme: theme,
                child: const TopProductsChart(),
              ),
            ],
            
            // Bottom spacing
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard({
    required AppThemeExtension theme,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
