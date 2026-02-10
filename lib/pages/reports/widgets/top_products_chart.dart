import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Widget que muestra los Top 10 productos más vendidos con diseño visual mejorado
class TopProductsChart extends StatelessWidget {
  const TopProductsChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.watch<SalesHistoryProvider>();

    // Agrupar productos por cantidad vendida y revenue
    final Map<String, Map<String, dynamic>> productData = {};
    for (final sale in salesHistoryProvider.sales) {
      for (final item in sale.items) {
        final productName = item.product.name;
        if (!productData.containsKey(productName)) {
          productData[productName] = {
            'product': item.product,
            'quantity': 0,
            'revenue': 0.0,
          };
        }
        productData[productName]!['quantity'] += item.quantity;
        productData[productName]!['revenue'] += item.subtotal;
      }
    }

    if (productData.isEmpty) {
      return _buildEmptyState(theme);
    }

    // Ordenar por cantidad vendida y tomar top 10
    final sorted = productData.entries.toList()
      ..sort((a, b) =>
          (b.value['quantity'] as int).compareTo(a.value['quantity'] as int));

    final top10 = sorted.take(10).toList();
    final maxQuantity = (top10.first.value['quantity'] as int).toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Top 10 Productos Más Vendidos',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: theme.success, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.trending_up,
                    size: 16,
                    color: theme.success,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Por Unidades',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: theme.success,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Products List
        ...List.generate(top10.length, (index) {
          final entry = top10[index];
          final product = entry.value['product'];
          final quantity = entry.value['quantity'] as int;
          final revenue = entry.value['revenue'] as double;
          final percentage = (quantity / maxQuantity) * 100;

          // Colors based on position
          final colors = [
            theme.success,
            theme.primary,
            theme.accent,
            theme.secondary,
            theme.warning,
            const Color(0xFF8B5CF6),
            const Color(0xFFEC4899),
            const Color(0xFF14B8A6),
            const Color(0xFFF97316),
            const Color(0xFF06B6D4),
          ];
          final color = colors[index % colors.length];

          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _ProductRankItem(
              rank: index + 1,
              productName: entry.key,
              category: product.category,
              quantity: quantity,
              revenue: revenue,
              percentage: percentage,
              color: color,
              theme: theme,
            ),
          );
        }),
      ],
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

class _ProductRankItem extends StatelessWidget {
  final int rank;
  final String productName;
  final String category;
  final int quantity;
  final double revenue;
  final double percentage;
  final Color color;
  final AppThemeExtension theme;

  const _ProductRankItem({
    required this.rank,
    required this.productName,
    required this.category,
    required this.quantity,
    required this.revenue,
    required this.percentage,
    required this.color,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    // Truncate long names
    final displayName = productName.length > 40
        ? '${productName.substring(0, 37)}...'
        : productName;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header Row
          Row(
            children: [
              // Rank Badge
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    '#$rank',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Product Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayName,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: theme.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      category,
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Stats
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        size: 14,
                        color: theme.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$quantity unid.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: theme.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    moneyFormat(revenue),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: theme.success,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percentage / 100,
              minHeight: 8,
              backgroundColor: theme.border,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}
