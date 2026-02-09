import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/sale_items_grid.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/sale_items_list.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/sale_totals.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/sale_actions.dart';

/// Venta Actual (Ticket) - Gestión del carrito
class CurrentSalePage extends StatelessWidget {
  const CurrentSalePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= PosConfig.mobileSize;
    final cartProvider = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: theme.background,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            _buildHeader(theme, cartProvider, isMobile),
            
            const SizedBox(height: 24),

            // Items table/list
            if (isMobile)
              const SaleItemsList()
            else
              const SaleItemsGrid(),

            const SizedBox(height: 24),

            // Totals
            const SaleTotals(),

            const SizedBox(height: 24),

            // Actions
            SaleActions(isMobile: isMobile),

            // Extra spacing for mobile
            if (isMobile) const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
    AppThemeExtension theme,
    CartProvider cartProvider,
    bool isMobile,
  ) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.secondary.withValues(alpha: 0.1),
            theme.secondary.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.secondary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.secondary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.receipt_long_rounded,
              color: theme.secondary,
              size: isMobile ? 28 : 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ticket en Construcción',
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: isMobile ? 18 : 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  cartProvider.items.isEmpty
                      ? 'Escanea productos para comenzar'
                      : '${cartProvider.itemCount} productos agregados',
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: isMobile ? 13 : 14,
                  ),
                ),
              ],
            ),
          ),
          if (!isMobile && cartProvider.items.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: theme.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: theme.success.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.shopping_bag_rounded,
                    color: theme.success,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${cartProvider.totalUnits} unidades',
                    style: TextStyle(
                      color: theme.success,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
