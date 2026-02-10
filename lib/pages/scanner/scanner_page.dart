import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/camera_simulator.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/scan_button.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/code_type_selector.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/manual_input.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/last_scanned_cards.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/sale_summary_widget.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/widgets/scanner_banner.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/sale_items_grid.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/widgets/payment_dialog.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Lector de Códigos (Landing Page)
/// Corazón del sistema POS - Escaneo y agregado de productos
class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final TextEditingController _manualCodeController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void dispose() {
    _manualCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= PosConfig.mobileSize;
    final scannerProvider = context.watch<ScannerProvider>();

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Banner informativo
          const ScannerBanner(),

          // Layout principal
          isMobile ? _buildMobileLayout() : _buildDesktopLayout(),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    final scannerProvider = context.watch<ScannerProvider>();
    final cartProvider = context.watch<CartProvider>();

    return Column(
      children: [
        // Parte superior: Scanner y Carrito
        LayoutBuilder(
          builder: (context, constraints) {
            final leftWidth = constraints.maxWidth * 0.4; // 40%
            final rightWidth =
                constraints.maxWidth * 0.6 - 24; // 60% menos el spacing

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Columna izquierda - Scanner y controles
                SizedBox(
                  width: leftWidth,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Selector de tipo de código (3 tabs: Barcode/QR/Manual)
                      CodeTypeSelector(
                        selectedType: scannerProvider.selectedCodeType,
                        onChanged: (type) {
                          setState(() {
                            scannerProvider.setCodeType(type);
                          });
                        },
                      ),

                      const SizedBox(height: 20),

                      // Simulador de cámara (solo si NO es tab manual)
                      if (scannerProvider.selectedCodeType != 'manual') ...[
                        CameraSimulator(
                          isScanning: scannerProvider.isScanning,
                          codeType: scannerProvider.selectedCodeType,
                          lastScannedCode: scannerProvider.showBarcodePreview &&
                                  scannerProvider.lastScanned.isNotEmpty
                              ? scannerProvider.lastScanned.first.code
                              : null,
                        ),
                        const SizedBox(height: 20),

                        // Botón de escaneo
                        Center(
                          child: ScanButton(
                            onPressed: _handleScan,
                            isScanning: scannerProvider.isScanning,
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Entrada manual (solo si tab manual seleccionada)
                      if (scannerProvider.selectedCodeType == 'manual')
                        ManualInput(
                          controller: _manualCodeController,
                          onSubmit: _handleManualSearch,
                          enabled: !scannerProvider.isScanning,
                        ),
                    ],
                  ),
                ),

                const SizedBox(width: 24),

                // Columna derecha - Resumen de venta
                SizedBox(
                  width: rightWidth,
                  child: _buildSaleSummaryPanel(),
                ),
              ],
            );
          },
        ),

        // Parte inferior: PlutoGrid con items del carrito (siempre visible)
        const SizedBox(height: 32),
        const SaleItemsGrid(), // PlutoGrid de Venta Actual
      ],
    );
  }

  Widget _buildMobileLayout() {
    final theme = AppTheme.of(context);
    final scannerProvider = context.watch<ScannerProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Selector de tipo de código
        CodeTypeSelector(
          selectedType: scannerProvider.selectedCodeType,
          onChanged: (type) {
            setState(() {
              scannerProvider.setCodeType(type);
            });
          },
        ),

        const SizedBox(height: 16),

        // Simulador de cámara (solo si NO es tab manual)
        if (scannerProvider.selectedCodeType != 'manual') ...[
          CameraSimulator(
            isScanning: scannerProvider.isScanning,
            codeType: scannerProvider.selectedCodeType,
            lastScannedCode: scannerProvider.showBarcodePreview &&
                    scannerProvider.lastScanned.isNotEmpty
                ? scannerProvider.lastScanned.first.code
                : null,
          ),

          const SizedBox(height: 16),

          // Botón de escaneo
          ScanButton(
            onPressed: _handleScan,
            isScanning: scannerProvider.isScanning,
            isMobile: true,
          ),

          const SizedBox(height: 24),
        ],

        // Entrada manual (solo si tab manual seleccionada)
        if (scannerProvider.selectedCodeType == 'manual') ...[
          ManualInput(
            controller: _manualCodeController,
            onSubmit: _handleManualSearch,
            enabled: !scannerProvider.isScanning,
          ),
          const SizedBox(height: 24),
        ],

        // Últimos escaneados
        const LastScannedCards(),

        const SizedBox(height: 24),

        // Resumen de venta
        const SaleSummaryWidget(isMobile: true),

        const SizedBox(
            height:
                80), // Espacio para evitar que el contenido quede debajo del bottomBar
      ],
    );
  }

  /// Panel de resumen de venta (solo totales)
  Widget _buildSaleSummaryPanel() {
    final theme = AppTheme.of(context);
    final cartProvider = context.watch<CartProvider>();

    final itemCount = cartProvider.items.length;
    final totalUnits =
        cartProvider.items.fold(0, (sum, item) => sum + item.quantity);
    final subtotal = cartProvider.subtotal;
    final tax = cartProvider.tax;
    final total = cartProvider.total;
    final hasItems = cartProvider.items.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(32),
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.shopping_cart_outlined,
                  color: theme.primary, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Productos en carrito',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: theme.textPrimary,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: theme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$itemCount Items ($totalUnits unidades)',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: theme.primary,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // Totales
          Column(
            children: [
              // Subtotal
              _buildTotalRow('Subtotal', subtotal, theme, isLight: true),
              const SizedBox(height: 18),

              // IVA
              _buildTotalRow('IVA', tax, theme, isLight: true, label2: '16%'),
              const SizedBox(height: 24),

              // Divider
              Divider(color: theme.border, thickness: 1.5),
              const SizedBox(height: 24),

              // Total
              _buildTotalRow('Total', total, theme, isTotal: true),
            ],
          ),

          const SizedBox(height: 32),

          // Botones de acción
          Row(
            children: [
              // Vaciar Ticket
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: hasItems
                      ? () => _confirmClearCart(context, cartProvider)
                      : null,
                  icon: const Icon(Icons.delete_outline_rounded, size: 20),
                  label: const Text('Vaciar Ticket',
                      style: TextStyle(fontSize: 15)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.error,
                    side: BorderSide(color: theme.error, width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              // Finalizar Venta
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: hasItems
                      ? () => _finalizeSale(context, cartProvider)
                      : null,
                  icon: const Icon(Icons.check_circle_rounded, size: 22),
                  label: const Text('Finalizar Venta',
                      style: TextStyle(fontSize: 15)),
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
      ),
    );
  }

  /// Helper para construir fila de total
  Widget _buildTotalRow(
    String label,
    double amount,
    AppThemeExtension theme, {
    bool isTotal = false,
    bool isLight = false,
    String? label2,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label2 != null ? '$label $label2' : label,
          style: TextStyle(
            fontSize: isTotal ? 24 : 18,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
            color: isLight ? theme.textSecondary : theme.textPrimary,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(
              horizontal: isTotal ? 20 : 16, vertical: isTotal ? 14 : 10),
          decoration: BoxDecoration(
            color:
                isTotal ? theme.success.withOpacity(0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '\$ ${amount.toStringAsFixed(2)} USD',
            style: TextStyle(
              fontSize: isTotal ? 26 : 19,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
              color: isTotal ? theme.success : theme.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  /// Maneja el escaneo simulado desde el dropdown de productos
  Future<void> _handleScan() async {
    final scannerProvider = context.read<ScannerProvider>();
    final inventoryProvider = context.read<InventoryProvider>();
    final cartProvider = context.read<CartProvider>();

    if (scannerProvider.isScanning) return;

    // Mostrar diálogo para seleccionar producto (simulación)
    final selectedProduct = await _showProductSelectorDialog();

    if (selectedProduct == null) return;

    // Simular escaneo del producto seleccionado
    final result = await scannerProvider.scanProduct(selectedProduct.code);

    if (!mounted) return;

    if (result != null && result.isSuccess) {
      // Agregar automáticamente al carrito
      cartProvider.addProduct(result.product!);

      // Mostrar feedback
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text('${result.product!.name} agregado al carrito'),
              ),
            ],
          ),
          backgroundColor: AppTheme.of(context).success,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    } else {
      // Producto no encontrado
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.error_outline_rounded, color: Colors.white),
              SizedBox(width: 12),
              Expanded(child: Text('Producto no encontrado')),
            ],
          ),
          backgroundColor: AppTheme.of(context).error,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  /// Muestra diálogo para seleccionar producto (demo)
  Future<dynamic> _showProductSelectorDialog() async {
    final inventoryProvider = context.read<InventoryProvider>();
    final theme = AppTheme.of(context);

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Seleccionar Producto'),
          content: SizedBox(
            width: 400,
            height: 400,
            child: ListView.builder(
              itemCount: inventoryProvider.products.length,
              itemBuilder: (context, index) {
                final product = inventoryProvider.products[index];
                return ListTile(
                  leading: Icon(
                    product.codeType == 'qr'
                        ? Icons.qr_code_2_rounded
                        : Icons.barcode_reader,
                    color: theme.primary,
                  ),
                  title: Text(product.name),
                  subtitle: Text(product.code),
                  onTap: () => Navigator.of(context).pop(product),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
          ],
        );
      },
    );
  }

  /// Maneja la búsqueda manual por código
  Future<void> _handleManualSearch() async {
    final code = _manualCodeController.text.trim();
    if (code.isEmpty) return;

    final scannerProvider = context.read<ScannerProvider>();
    final cartProvider = context.read<CartProvider>();
    final theme = AppTheme.of(context);

    final result = await scannerProvider.scanProduct(code);

    if (!mounted) return;

    if (result != null && result.isSuccess) {
      cartProvider.addProduct(result.product!);
      _manualCodeController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_rounded, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text('${result.product!.name} agregado al carrito'),
              ),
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
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(child: Text('Código $code no encontrado')),
            ],
          ),
          backgroundColor: theme.error,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  /// Maneja la subida de imagen para escaneo con ML Kit (mobile)
  Future<void> _handleImageUpload() async {
    try {
      // Seleccionar imagen de galería
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
      );

      if (image == null) return;

      // Procesar imagen con ML Kit
      final inputImage = InputImage.fromFilePath(image.path);
      final barcodeScanner = BarcodeScanner();

      final List<Barcode> barcodes =
          await barcodeScanner.processImage(inputImage);

      await barcodeScanner.close();

      if (!mounted) return;

      if (barcodes.isEmpty) {
        // No se detectó ningún código
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.error_outline_rounded, color: Colors.white),
                SizedBox(width: 12),
                Expanded(
                  child: Text('No se detectó ningún código en la imagen'),
                ),
              ],
            ),
            backgroundColor: AppTheme.of(context).warning,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
        return;
      }

      // Tomar el primer código detectado
      final detectedCode = barcodes.first.rawValue ?? '';
      if (detectedCode.isEmpty) return;

      // Buscar producto y agregar al carrito
      final scannerProvider = context.read<ScannerProvider>();
      final cartProvider = context.read<CartProvider>();
      final theme = AppTheme.of(context);

      final result = await scannerProvider.scanProduct(detectedCode);

      if (!mounted) return;

      if (result != null && result.isSuccess) {
        cartProvider.addProduct(result.product!);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('${result.product!.name} agregado al carrito'),
                ),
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
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline_rounded, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Text('Código $detectedCode no encontrado'),
                ),
              ],
            ),
            backgroundColor: theme.error,
            duration: const Duration(seconds: 3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(child: Text('Error al procesar imagen: $e')),
            ],
          ),
          backgroundColor: AppTheme.of(context).error,
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    }
  }

  /// Confirmar y vaciar el carrito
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

  /// Finalizar venta con diálogo de pago
  Future<void> _finalizeSale(
    BuildContext context,
    CartProvider cartProvider,
  ) async {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.read<SalesHistoryProvider>();

    // Crear venta temporal (sin guardar aún)
    final tempTotal = cartProvider.total;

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

  /// Helper para construir detalle de pago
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
