import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Widget que muestra 4 KPIs principales en tarjetas
/// - Ventas del Día
/// - Productos Vendidos
/// - Ticket Promedio
/// - Categoría Top
class KpiCards extends StatelessWidget {
  const KpiCards({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.watch<SalesHistoryProvider>();
    final inventoryProvider = context.watch<InventoryProvider>();

    // Calcular fecha de hoy (8 de febrero 2026)
    final today = DateTime(2026, 2, 8);

    // Filtrar ventas del día
    final todaySales = salesHistoryProvider.sales.where((sale) {
      return sale.date.year == today.year &&
          sale.date.month == today.month &&
          sale.date.day == today.day;
    }).toList();

    // Calcular KPIs
    final totalSales = todaySales.length;
    final totalRevenue = todaySales.fold<double>(
      0.0,
      (sum, sale) => sum + sale.total,
    );
    final totalProducts = todaySales.fold<int>(
      0,
      (sum, sale) => sum + sale.itemCount,
    );
    final averageTicket = totalSales > 0 ? totalRevenue / totalSales : 0.0;

    // Calcular categoría top (por ingresos)
    final Map<String, double> categoryRevenue = {};
    for (final sale in todaySales) {
      for (final item in sale.items) {
        final category = item.product.category;
        categoryRevenue[category] =
            (categoryRevenue[category] ?? 0.0) + item.subtotal;
      }
    }

    String topCategory = 'N/A';
    double topCategoryRevenue = 0.0;
    if (categoryRevenue.isNotEmpty) {
      final sorted = categoryRevenue.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      topCategory = sorted.first.key;
      topCategoryRevenue = sorted.first.value;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive: 2 columnas en mobile, 4 en desktop
        final isMobile = constraints.maxWidth < 768;
        final crossAxisCount = isMobile ? 2 : 4;

        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: crossAxisCount,
          childAspectRatio: isMobile ? 1.3 : 2.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _KpiCard(
              title: 'Ventas del Día',
              value: moneyFormat(totalRevenue),
              subtitle: '$totalSales ventas',
              icon: Icons.shopping_cart,
              color: theme.success,
              backgroundColor: theme.success.withOpacity(0.1),
            ),
            _KpiCard(
              title: 'Productos Vendidos',
              value: '$totalProducts',
              subtitle: 'unidades',
              icon: Icons.inventory_2,
              color: theme.accent,
              backgroundColor: theme.accent.withOpacity(0.1),
            ),
            _KpiCard(
              title: 'Ticket Promedio',
              value: moneyFormat(averageTicket),
              subtitle: 'por venta',
              icon: Icons.receipt_long,
              color: theme.warning,
              backgroundColor: theme.warning.withOpacity(0.1),
            ),
            _KpiCard(
              title: 'Categoría Top',
              value: topCategory,
              subtitle: moneyFormat(topCategoryRevenue),
              icon: Icons.trending_up,
              color: theme.primary,
              backgroundColor: theme.primary.withOpacity(0.1),
            ),
          ],
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color backgroundColor;

  const _KpiCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Row(
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 28,
            ),
          ),

          const SizedBox(width: 16),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Title
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.textSecondary,
                    letterSpacing: 0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 4),

                // Value
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: theme.textPrimary,
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 2),

                // Subtitle
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    color: theme.textDisabled,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
