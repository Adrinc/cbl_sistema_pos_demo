import 'package:flutter/foundation.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/data/mock_data.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Provider para gestión de escaneo de códigos
class ScannerProvider extends ChangeNotifier {
  final List<ScanResult> _lastScanned = [];
  bool _isScanning = false;
  String _selectedCodeType = 'barcode'; // 'barcode' | 'qr'

  List<ScanResult> get lastScanned => List.unmodifiable(_lastScanned);
  bool get isScanning => _isScanning;
  String get selectedCodeType => _selectedCodeType;

  /// Cambiar tipo de código (barcode o QR)
  void setCodeType(String codeType) {
    if (_selectedCodeType != codeType) {
      _selectedCodeType = codeType;
      notifyListeners();
    }
  }

  /// Iniciar animación de escaneo
  void startScanning() {
    _isScanning = true;
    notifyListeners();
  }

  /// Detener animación de escaneo
  void stopScanning() {
    _isScanning = false;
    notifyListeners();
  }

  /// Escanear producto por código
  Future<ScanResult> scanProduct(String code) async {
    startScanning();

    // Simular delay del escaneo
    await Future.delayed(
      Duration(milliseconds: ScanningConfig.scanAnimationDuration),
    );

    // Buscar producto
    final product = MockData.findProductByCode(code);

    final result = product != null
        ? ScanResult.success(
            code: code,
            codeType: _selectedCodeType,
            product: product,
          )
        : ScanResult.notFound(
            code: code,
            codeType: _selectedCodeType,
          );

    // Agregar a historial (máximo 3)
    _addToHistory(result);

    stopScanning();

    return result;
  }

  /// Agregar resultado al historial de últimos escaneados
  void _addToHistory(ScanResult result) {
    // Solo agregar si fue exitoso
    if (result.isSuccess) {
      // Eliminar si ya existe (evitar duplicados)
      _lastScanned.removeWhere((r) => r.product?.id == result.product?.id);

      // Agregar al principio
      _lastScanned.insert(0, result);

      // Mantener solo los últimos N
      if (_lastScanned.length > ScanningConfig.lastScannedCount) {
        _lastScanned.removeLast();
      }

      notifyListeners();
    }
  }

  /// Eliminar un item del historial
  void removeFromHistory(String productId) {
    _lastScanned.removeWhere((r) => r.product?.id == productId);
    notifyListeners();
  }

  /// Limpiar historial
  void clearHistory() {
    _lastScanned.clear();
    notifyListeners();
  }

  /// Obtener último producto escaneado
  ScanResult? get lastResult {
    return _lastScanned.isEmpty ? null : _lastScanned.first;
  }
}
