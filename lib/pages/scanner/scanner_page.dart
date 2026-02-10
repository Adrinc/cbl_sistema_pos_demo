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

    return LayoutBuilder(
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
                  // Selector de tipo de código
                  CodeTypeSelector(
                    selectedType: scannerProvider.selectedCodeType,
                    onChanged: (type) {
                      setState(() {
                        scannerProvider.setCodeType(type);
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // Simulador de cámara
                  CameraSimulator(
                    isScanning: scannerProvider.isScanning,
                    codeType: scannerProvider.selectedCodeType,
                    lastScannedCode: scannerProvider.lastScanned.isNotEmpty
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

                  // Entrada manual
                  ManualInput(
                    controller: _manualCodeController,
                    onSubmit: _handleManualSearch,
                    enabled: !scannerProvider.isScanning,
                  ),
                ],
              ),
            ),

            const SizedBox(width: 24),

            // Columna derecha - Últimos escaneados y resumen
            SizedBox(
              width: rightWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const LastScannedCards(),
                  const SizedBox(height: 24),
                  const SaleSummaryWidget(),
                ],
              ),
            ),
          ],
        );
      },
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

        // Simulador de cámara
        CameraSimulator(
          isScanning: scannerProvider.isScanning,
          codeType: scannerProvider.selectedCodeType,
          lastScannedCode: scannerProvider.lastScanned.isNotEmpty
              ? scannerProvider.lastScanned.first.code
              : null,
        ),

        const SizedBox(height: 16),

        // Botones de escaneo
        Row(
          children: [
            Expanded(
              flex: 2,
              child: ScanButton(
                onPressed: _handleScan,
                isScanning: scannerProvider.isScanning,
                isMobile: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed:
                    scannerProvider.isScanning ? null : _handleImageUpload,
                icon: const Icon(Icons.photo_library_rounded, size: 20),
                label: const Text('Foto'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.secondary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Entrada manual
        ManualInput(
          controller: _manualCodeController,
          onSubmit: _handleManualSearch,
          enabled: !scannerProvider.isScanning,
        ),

        const SizedBox(height: 24),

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
}
