import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Carrito de productos escaneados (sin límite)
class LastScannedCards extends StatelessWidget {
  const LastScannedCards({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final cartProvider = context.watch<CartProvider>();
    final isMobile = MediaQuery.of(context).size.width <= 768;

    if (cartProvider.items.isEmpty) {
      return _buildEmptyState(theme, isMobile);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header con título y botones (responsive)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(
                    Icons.shopping_cart_rounded,
                    color: theme.primary,
                    size: isMobile ? 20 : 22,
                  ),
                  SizedBox(width: isMobile ? 6 : 10),
                  if (!isMobile)
                    Text(
                      'Carrito de Escaneados',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  if (isMobile)
                    Text(
                      'Carrito',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  SizedBox(width: isMobile ? 6 : 8),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 8 : 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.primary.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${cartProvider.items.length}',
                      style: TextStyle(
                        color: theme.primary,
                        fontSize: isMobile ? 11 : 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Botón limpiar carrito (más visible y profesional)
            ElevatedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('¿Vaciar carrito?'),
                    content: const Text(
                      'Estás a punto de eliminar todos los productos escaneados. Esta acción no se puede deshacer.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(
                          'Cancelar',
                          style: TextStyle(color: theme.textSecondary),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          cartProvider.clearCart();
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Row(
                                children: [
                                  Icon(
                                    Icons.check_circle_rounded,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  SizedBox(width: 12),
                                  Text('Carrito vaciado'),
                                ],
                              ),
                              backgroundColor: theme.warning,
                              duration: const Duration(seconds: 2),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.error,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        child: const Text('Vaciar carrito'),
                      ),
                    ],
                  ),
                );
              },
              icon: Icon(
                Icons.delete_sweep_rounded,
                size: isMobile ? 16 : 18,
              ),
              label: Text(isMobile ? 'Vaciar' : 'Vaciar carrito'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.error,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 10 : 16,
                  vertical: isMobile ? 8 : 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Lista de productos del carrito con scroll (más recientes arriba)
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 400),
          child: ListView.separated(
            shrinkWrap: true,
            reverse: true, // Invertir para mostrar los más recientes arriba
            itemCount: cartProvider.items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              // Acceder en orden reverso
              final cartItem =
                  cartProvider.items[cartProvider.items.length - 1 - index];
              return _buildCartItemCard(
                context,
                theme,
                cartItem,
                isMobile,
              );
            },
          ),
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

  Widget _buildCartItemCard(
    BuildContext context,
    AppThemeExtension theme,
    SaleItem cartItem,
    bool isMobile,
  ) {
    final cartProvider = context.read<CartProvider>();
    final product = cartItem.product;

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
        padding: EdgeInsets.all(isMobile ? 10 : 14),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: theme.border,
            width: 1,
          ),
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
              width: isMobile ? 40 : 56,
              height: isMobile ? 40 : 56,
              decoration: BoxDecoration(
                color: theme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                product.codeType == 'qr'
                    ? Icons.qr_code_2_rounded
                    : Icons.barcode_reader,
                color: theme.primary,
                size: isMobile ? 20 : 28,
              ),
            ),
            SizedBox(width: isMobile ? 8 : 12),

            // Info del producto (compacta en mobile)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: TextStyle(
                      color: theme.textPrimary,
                      fontSize: isMobile ? 13 : 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // En mobile mostrar precio directamente aquí
                  if (isMobile) ...[
                    Row(
                      children: [
                        Text(
                          moneyFormat(product.price),
                          style: TextStyle(
                            color: theme.success,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.success.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'x${cartItem.quantity}',
                            style: TextStyle(
                              color: theme.success,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ] else ...[
                    Row(
                      children: [
                        Text(
                          product.code,
                          style: TextStyle(
                            color: theme.textSecondary,
                            fontSize: 10,
                            fontFamily: 'monospace',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.textSecondary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            product.category,
                            style: TextStyle(
                              color: theme.textSecondary,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),

            SizedBox(width: isMobile ? 6 : 12),

            // Precio desktop
            if (!isMobile)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: theme.background,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: theme.border.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      moneyFormat(product.price),
                      style: TextStyle(
                        color: theme.success,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: theme.success.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'En carrito: ${cartItem.quantity}',
                        style: TextStyle(
                          color: theme.success,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // Controles de cantidad (más compactos en mobile)
            SizedBox(width: isMobile ? 6 : 12),
            Container(
              decoration: BoxDecoration(
                color: theme.background,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.border),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 2 : 4,
                vertical: isMobile ? 2 : 4,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Botón quitar
                  SizedBox(
                    width: isMobile ? 28 : 36,
                    height: isMobile ? 28 : 36,
                    child: IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Eliminar producto'),
                            content: Text(
                              '¿Eliminar "${product.name}" del carrito?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Cancelar'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  cartProvider.removeItem(cartItem.id);
                                  Navigator.pop(ctx);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.error,
                                ),
                                child: const Text('Eliminar'),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.remove_rounded,
                        size: isMobile ? 16 : 18,
                        color: theme.error,
                      ),
                      tooltip: 'Eliminar del carrito',
                      padding: EdgeInsets.zero,
                    ),
                  ),

                  // Cantidad
                  Container(
                    width: isMobile ? 32 : 44,
                    decoration: BoxDecoration(
                      color: theme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Text(
                        '${cartItem.quantity}',
                        style: TextStyle(
                          color: theme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: isMobile ? 13 : 14,
                        ),
                      ),
                    ),
                  ),

                  // Botón agregar más
                  SizedBox(
                    width: isMobile ? 28 : 36,
                    height: isMobile ? 28 : 36,
                    child: IconButton(
                      onPressed: () {
                        cartProvider.addProduct(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '+1 ${product.name}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            backgroundColor: theme.success,
                            duration: const Duration(milliseconds: 800),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.add_rounded,
                        size: isMobile ? 16 : 18,
                        color: theme.success,
                      ),
                      tooltip: 'Agregar una unidad más',
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
