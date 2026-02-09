import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';
import 'package:lector_codigos_barra_demo/widgets/status_badge.dart';

/// Tarjeta de producto para mostrar en listas/grids
class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;
  final bool showStock;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onAddToCart,
    this.showStock = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: theme.border, width: 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Icono de tipo de código
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: theme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      product.codeType == 'qr'
                          ? Icons.qr_code_rounded
                          : Icons.barcode_reader,
                      size: 20,
                      color: theme.primary,
                    ),
                  ),
                  const Spacer(),
                  // Badge de stock
                  if (showStock) _buildStockBadge(theme),
                ],
              ),

              const SizedBox(height: 12),

              // Nombre del producto
              Text(
                product.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: theme.textPrimary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 8),

              // Categoría y marca
              if (product.brand != null)
                Text(
                  product.brand!,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.textSecondary,
                  ),
                ),

              const SizedBox(height: 4),

              Text(
                product.category,
                style: TextStyle(
                  fontSize: 12,
                  color: theme.textSecondary,
                ),
              ),

              const SizedBox(height: 12),

              // Precio
              Row(
                children: [
                  Text(
                    moneyFormat(product.price),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: theme.success,
                    ),
                  ),
                  const Spacer(),
                  // Botón agregar
                  if (onAddToCart != null)
                    IconButton(
                      onPressed: onAddToCart,
                      icon: const Icon(Icons.add_shopping_cart_rounded),
                      color: theme.primary,
                      tooltip: 'Agregar al carrito',
                      style: IconButton.styleFrom(
                        backgroundColor: theme.primary.withOpacity(0.1),
                      ),
                    ),
                ],
              ),

              // Código
              const SizedBox(height: 8),
              Text(
                'Código: ${product.code}',
                style: TextStyle(
                  fontSize: 11,
                  color: theme.textDisabled,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStockBadge(AppThemeExtension theme) {
    if (product.stock == 0) {
      return StatusBadge.error(
        label: 'Agotado',
        icon: Icons.remove_circle_rounded,
      );
    } else if (product.stock <= 10) {
      return StatusBadge.warning(
        label: 'Stock: ${product.stock}',
        icon: Icons.warning_amber_rounded,
      );
    } else {
      return StatusBadge.success(
        label: 'Stock: ${product.stock}',
        icon: Icons.check_circle_rounded,
      );
    }
  }
}
