import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';
import 'package:lector_codigos_barra_demo/functions/date_time_format.dart';

/// Dialog modal con el detalle completo de una venta
/// Muestra: Header con datos generales + Lista de productos + Totales
class SaleDetailDialog extends StatelessWidget {
  final Sale sale;

  const SaleDetailDialog({
    super.key,
    required this.sale,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final shortId = sale.id.substring(sale.id.length - 8).toUpperCase();

    return Dialog(
      backgroundColor: theme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 600,
          maxHeight: 700,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.primary.withOpacity(0.05),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                border: Border(
                  bottom: BorderSide(color: theme.border),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título y botón cerrar
                  Row(
                    children: [
                      Icon(
                        Icons.receipt_long_rounded,
                        color: theme.primary,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Detalle de Venta',
                              style: TextStyle(
                                color: theme.textPrimary,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Ticket #$shortId',
                              style: TextStyle(
                                color: theme.primary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'monospace',
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: Icon(Icons.close, color: theme.textSecondary),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Información general
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: theme.border),
                    ),
                    child: Column(
                      children: [
                        _buildInfoRow(
                          icon: Icons.calendar_today_rounded,
                          label: 'Fecha y Hora',
                          value: dateTimeFormat(sale.date),
                          theme: theme,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          icon: Icons.person_rounded,
                          label: 'Cajero',
                          value: sale.cashier,
                          theme: theme,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          icon: Icons.shopping_bag_rounded,
                          label: 'Productos',
                          value: '${sale.itemCount} ${sale.itemCount == 1 ? 'artículo' : 'artículos'}',
                          theme: theme,
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          icon: Icons.check_circle_rounded,
                          label: 'Estado',
                          value: sale.status == 'completed' ? 'Completada' : 'Cancelada',
                          theme: theme,
                          valueColor: sale.status == 'completed' ? theme.success : theme.error,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Lista de productos
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Productos Vendidos',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Lista scrolleable
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: theme.border),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListView.separated(
                          padding: const EdgeInsets.all(8),
                          itemCount: sale.items.length,
                          separatorBuilder: (context, index) => Divider(
                            color: theme.border,
                            height: 1,
                          ),
                          itemBuilder: (context, index) {
                            final item = sale.items[index];
                            return _buildProductItem(item, theme);
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Footer con totales
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
                border: Border(
                  top: BorderSide(color: theme.border),
                ),
              ),
              child: Column(
                children: [
                  _buildTotalRow('Subtotal', sale.subtotal, theme, false),
                  const SizedBox(height: 8),
                  _buildTotalRow('IVA (16%)', sale.tax, theme, false),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: theme.success, width: 2),
                    ),
                    child: _buildTotalRow('TOTAL', sale.total, theme, true),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Fila de información general
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required AppThemeExtension theme,
    Color? valueColor,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: theme.textSecondary,
        ),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: TextStyle(
            color: theme.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: valueColor ?? theme.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  /// Item de producto en la lista
  Widget _buildProductItem(SaleItem item, AppThemeExtension theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Cantidad
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: theme.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: theme.accent.withOpacity(0.3)),
            ),
            alignment: Alignment.center,
            child: Text(
              '${item.quantity}x',
              style: TextStyle(
                color: theme.accent,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Información del producto
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      item.product.codeType == 'barcode'
                          ? Icons.barcode_reader
                          : Icons.qr_code_2_rounded,
                      size: 12,
                      color: theme.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      item.product.code,
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 11,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      moneyFormat(item.product.price),
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Subtotal
          Text(
            moneyFormat(item.subtotal),
            style: TextStyle(
              color: theme.success,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  /// Fila de total
  Widget _buildTotalRow(
    String label,
    double amount,
    AppThemeExtension theme,
    bool isFinal,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isFinal ? theme.success : theme.textSecondary,
            fontSize: isFinal ? 18 : 14,
            fontWeight: isFinal ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
        Text(
          moneyFormat(amount),
          style: TextStyle(
            color: isFinal ? theme.success : theme.textPrimary,
            fontSize: isFinal ? 20 : 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
