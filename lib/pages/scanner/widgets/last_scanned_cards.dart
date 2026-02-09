import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Últimos productos escaneados (máx 3)
class LastScannedCards extends StatelessWidget {
  const LastScannedCards({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final scannerProvider = context.watch<ScannerProvider>();
    final isMobile = MediaQuery.of(context).size.width <= 768;

    if (scannerProvider.lastScanned.isEmpty) {
      return _buildEmptyState(theme, isMobile);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.history_rounded,
                  size: 20,
                  color: theme.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Últimos Escaneados',
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            if (scannerProvider.lastScanned.isNotEmpty)
              TextButton.icon(
                onPressed: () => scannerProvider.clearHistory(),
                icon: const Icon(Icons.delete_outline_rounded, size: 16),
                label: const Text('Limpiar'),
                style: TextButton.styleFrom(
                  foregroundColor: theme.textSecondary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: scannerProvider.lastScanned.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final scanResult = scannerProvider.lastScanned[index];
            if (scanResult.product == null) {
              return _buildNotFoundCard(theme, scanResult);
            }
            return _buildProductCard(
              context,
              theme,
              scanResult.product!,
              isMobile,
            );
          },
        ),
      ],
    );
  }

  Widget _buildEmptyState(AppThemeExtension theme, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 32 : 48),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.qr_code_scanner_rounded,
              size: isMobile ? 48 : 64,
              color: theme.textDisabled,
            ),
            const SizedBox(height: 16),
            Text(
              'Aún no has escaneado productos',
              style: TextStyle(
                color: theme.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Escanea un código para comenzar',
              style: TextStyle(
                color: theme.textDisabled,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotFoundCard(AppThemeExtension theme, ScanResult scanResult) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: theme.error.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.error.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.error_outline_rounded,
              color: theme.error,
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Producto no encontrado',
                  style: TextStyle(
                    color: theme.error,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Código: ${scanResult.code}',
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    AppThemeExtension theme,
    Product product,
    bool isMobile,
  ) {
    final cartProvider = context.read<CartProvider>();

    return Dismissible(
      key: Key(product.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: theme.error,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.white,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.border, width: 1),
          boxShadow: [
            BoxShadow(
              color: theme.textPrimary.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icono de tipo de código
            Container(
              width: isMobile ? 40 : 48,
              height: isMobile ? 40 : 48,
              decoration: BoxDecoration(
                color: theme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                product.codeType == 'qr'
                    ? Icons.qr_code_2_rounded
                    : Icons.barcode_reader,
                color: theme.primary,
                size: isMobile ? 20 : 24,
              ),
            ),
            const SizedBox(width: 12),

            // Info del producto
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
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
                      Text(
                        product.code,
                        style: TextStyle(
                          color: theme.textSecondary,
                          fontSize: 11,
                          fontFamily: 'monospace',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.secondary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product.category,
                          style: TextStyle(
                            color: theme.secondary,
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

            // Precio
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatCurrency(product.price),
                  style: TextStyle(
                    color: theme.success,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Stock: ${product.stock}',
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),

            // Botón agregar
            const SizedBox(width: 8),
            IconButton(
              onPressed: () {
                cartProvider.addProduct(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} agregado al carrito'),
                    backgroundColor: theme.success,
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                );
              },
              icon: Icon(
                Icons.add_shopping_cart_rounded,
                color: theme.primary,
                size: 20,
              ),
              tooltip: 'Agregar al carrito',
              style: IconButton.styleFrom(
                backgroundColor: theme.primary.withValues(alpha: 0.1),
                padding: const EdgeInsets.all(8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
