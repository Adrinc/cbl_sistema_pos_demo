import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Widget que muestra alertas de productos con stock bajo
/// Productos con stock <= 10 unidades
class StockAlerts extends StatefulWidget {
  const StockAlerts({super.key});

  @override
  State<StockAlerts> createState() => _StockAlertsState();
}

class _StockAlertsState extends State<StockAlerts> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final inventoryProvider = context.watch<InventoryProvider>();

    // Obtener productos con stock bajo
    final lowStockProducts = inventoryProvider.products
        .where((p) => p.stock <= 10 && p.stock > 0)
        .toList();

    final outOfStockProducts =
        inventoryProvider.products.where((p) => p.stock == 0).toList();

    final totalAlerts = lowStockProducts.length + outOfStockProducts.length;

    if (totalAlerts == 0) {
      return _buildNoAlerts(theme);
    }

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.warning.withOpacity(0.1),
                borderRadius: _isExpanded
                    ? const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        topRight: Radius.circular(12),
                      )
                    : BorderRadius.circular(12),
                border: _isExpanded
                    ? Border(
                        bottom:
                            BorderSide(color: theme.warning.withOpacity(0.3)),
                      )
                    : null,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: theme.warning.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.warning_rounded,
                      color: theme.warning,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alertas de Stock',
                          style: TextStyle(
                            color: theme.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$totalAlerts producto${totalAlerts != 1 ? "s" : ""} requieren atención',
                          style: TextStyle(
                            color: theme.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.warning.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.warning, width: 1.5),
                    ),
                    child: Text(
                      totalAlerts.toString(),
                      style: TextStyle(
                        color: theme.warning,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: theme.warning,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          // Lista de productos con alertas (colapsable)
          if (_isExpanded)
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 768;
                final maxHeight = isMobile ? 250.0 : 400.0;

                return Container(
                  constraints: BoxConstraints(maxHeight: maxHeight),
                  child: ListView(
                    padding: EdgeInsets.all(isMobile ? 12 : 16),
                    children: [
                      // Productos agotados
                      if (outOfStockProducts.isNotEmpty) ...[
                        _buildSectionHeader('Agotados',
                            outOfStockProducts.length, theme.error, theme),
                        SizedBox(height: isMobile ? 8 : 12),
                        ...outOfStockProducts.map((product) =>
                            _buildAlertCard(product, theme, true, isMobile)),
                        SizedBox(height: isMobile ? 12 : 16),
                      ],

                      // Productos con stock bajo
                      if (lowStockProducts.isNotEmpty) ...[
                        _buildSectionHeader('Stock Bajo',
                            lowStockProducts.length, theme.warning, theme),
                        SizedBox(height: isMobile ? 8 : 12),
                        ...lowStockProducts.map((product) =>
                            _buildAlertCard(product, theme, false, isMobile)),
                      ],
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  /// Widget cuando no hay alertas
  Widget _buildNoAlerts(AppThemeExtension theme) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.success.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle_rounded,
              size: 48,
              color: theme.success,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Todo en orden',
            style: TextStyle(
              color: theme.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No hay productos con stock bajo',
            style: TextStyle(
              color: theme.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  /// Header de sección
  Widget _buildSectionHeader(
      String title, int count, Color color, AppThemeExtension theme) {
    return Row(
      children: [
        Icon(
          Icons.inventory_2_rounded,
          size: 18,
          color: color,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: theme.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            count.toString(),
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  /// Card de alerta de producto
  Widget _buildAlertCard(Product product, AppThemeExtension theme,
      bool isOutOfStock, bool isMobile) {
    final statusColor = isOutOfStock ? theme.error : theme.warning;
    final statusIcon =
        isOutOfStock ? Icons.cancel_rounded : Icons.warning_rounded;
    final statusText = isOutOfStock ? 'AGOTADO' : 'STOCK BAJO';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.all(isMobile ? 8 : 12),
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: statusColor.withOpacity(0.3), width: 1),
      ),
      child: Row(
        children: [
          // Icono de alerta
          Container(
            padding: EdgeInsets.all(isMobile ? 6 : 8),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              statusIcon,
              color: statusColor,
              size: isMobile ? 18 : 20,
            ),
          ),

          SizedBox(width: isMobile ? 8 : 12),

          // Información del producto
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nombre
                Text(
                  product.name,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: isMobile ? 13 : 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: isMobile ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: isMobile ? 2 : 4),

                // Detalles
                Row(
                  children: [
                    // Código
                    Icon(
                      product.codeType == 'barcode'
                          ? Icons.barcode_reader
                          : Icons.qr_code_2_rounded,
                      size: 14,
                      color: theme.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      product.code,
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Categoría
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: theme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        product.category,
                        style: TextStyle(
                          color: theme.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Stock y precio
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Estado
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: statusColor, width: 1),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 6),

              // Stock actual
              Text(
                '${product.stock} ${product.unit}',
                style: TextStyle(
                  color: statusColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),

              // Precio
              Text(
                moneyFormat(product.price),
                style: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
