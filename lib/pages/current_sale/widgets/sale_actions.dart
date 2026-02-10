import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/payment_dialog.dart';

/// Botones de acción para la venta
class SaleActions extends StatelessWidget {
  final bool isMobile;

  const SaleActions({
    super.key,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final cartProvider = context.watch<CartProvider>();
    final hasItems = cartProvider.items.isNotEmpty;

    if (isMobile) {
      return Column(
        children: [
          // Seguir escaneando
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                context.go(Routes.scanner);
                context
                    .read<NavigationProvider>()
                    .setCurrentRoute(Routes.scanner);
              },
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              label: const Text('Seguir Escaneando'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Vaciar
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: hasItems
                      ? () => _confirmClearCart(context, cartProvider)
                      : null,
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: const Text('Vaciar'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.error,
                    side: BorderSide(color: theme.error),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Finalizar
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: hasItems
                      ? () => _finalizeSale(context, cartProvider)
                      : null,
                  icon: const Icon(Icons.check_circle_rounded, size: 20),
                  label: const Text('Finalizar Venta'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.success,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }

    // Desktop layout
    return Row(
      children: [
        // Seguir escaneando
        OutlinedButton.icon(
          onPressed: () {
            context.go(Routes.scanner);
            context.read<NavigationProvider>().setCurrentRoute(Routes.scanner);
          },
          icon: const Icon(Icons.arrow_back_rounded, size: 18),
          label: const Text('Seguir Escaneando'),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
          ),
        ),

        const Spacer(),

        // Vaciar carrito
        OutlinedButton.icon(
          onPressed:
              hasItems ? () => _confirmClearCart(context, cartProvider) : null,
          icon: const Icon(Icons.delete_outline_rounded, size: 18),
          label: const Text('Vaciar Ticket'),
          style: OutlinedButton.styleFrom(
            foregroundColor: theme.error,
            side: BorderSide(color: theme.error),
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),
          ),
        ),

        const SizedBox(width: 16),

        // Finalizar venta
        ElevatedButton.icon(
          onPressed:
              hasItems ? () => _finalizeSale(context, cartProvider) : null,
          icon: const Icon(Icons.check_circle_rounded, size: 20),
          label: const Text('Finalizar Venta'),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.success,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmClearCart(
    BuildContext context,
    CartProvider cartProvider,
  ) async {
    final theme = AppTheme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.warning_rounded, color: theme.warning, size: 28),
              const SizedBox(width: 12),
              const Text('Vaciar Carrito'),
            ],
          ),
          content: const Text(
            '¿Estás seguro de que deseas vaciar el carrito?\n\n'
            'Se eliminarán todos los productos y esta acción no se puede deshacer.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.error,
                foregroundColor: Colors.white,
              ),
              child: const Text('Vaciar Carrito'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      cartProvider.clearCart();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle_rounded, color: Colors.white),
              SizedBox(width: 12),
              Text('Carrito vaciado'),
            ],
          ),
          backgroundColor: theme.success,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  Future<void> _finalizeSale(
    BuildContext context,
    CartProvider cartProvider,
  ) async {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.read<SalesHistoryProvider>();

    // Crear venta temporal (sin guardar aún)
    final tempTotal = cartProvider.total;
    final tempItems = List.from(cartProvider.items);

    // Mostrar diálogo de pago
    final paymentResult = await showDialog<Map<String, dynamic>>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return PaymentDialog(
          totalAmount: tempTotal,
          saleId: 'TEMP-${DateTime.now().millisecondsSinceEpoch}',
        );
      },
    );

    if (!context.mounted) return;

    // Si el pago no fue confirmado, salir
    if (paymentResult == null || paymentResult['confirmed'] != true) {
      return;
    }

    // Crear venta con la información del pago
    final sale = salesHistoryProvider.createSaleFromCart(
      items: cartProvider.items,
      cashier: 'Cajero Demo',
    );

    if (!context.mounted) return;

    // Mostrar diálogo de confirmación con detalles del pago
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.check_circle_rounded,
                  color: theme.success,
                  size: 32,
                ),
              ),
              const SizedBox(width: 12),
              const Text('¡Venta Finalizada!'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ticket #${sale.id}'),
              const SizedBox(height: 16),
              _buildPaymentDetail(
                  'Total:', moneyFormat(sale.total), theme.textPrimary),
              const SizedBox(height: 8),
              _buildPaymentDetail('Recibido:',
                  moneyFormat(paymentResult['received']), theme.textSecondary),
              const SizedBox(height: 8),
              _buildPaymentDetail(
                'Cambio:',
                moneyFormat(paymentResult['change']),
                theme.success,
                isBold: true,
              ),
              const Divider(height: 24),
              Text(
                '${sale.itemCount} productos vendidos',
                style: TextStyle(color: theme.textSecondary),
              ),
            ],
          ),
          actions: [
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                // Regresar al scanner
                context.go(Routes.scanner);
                context
                    .read<NavigationProvider>()
                    .setCurrentRoute(Routes.scanner);
              },
              icon: const Icon(Icons.receipt_long_rounded),
              label: const Text('Nueva Venta'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.success,
              ),
            ),
          ],
        );
      },
    );

    if (!context.mounted) return;

    // Limpiar carrito
    cartProvider.clearCart();
  }

  Widget _buildPaymentDetail(String label, String value, Color color,
      {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: isBold ? 18 : 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
