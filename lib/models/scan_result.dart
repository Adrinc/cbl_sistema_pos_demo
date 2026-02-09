import 'package:lector_codigos_barra_demo/models/product.dart';

/// Resultado de un escaneo de código (barras o QR)
class ScanResult {
  final String code;
  final String codeType; // 'barcode' | 'qr'
  final DateTime timestamp;
  final Product? product; // null si no se encontró el producto

  ScanResult({
    required this.code,
    required this.codeType,
    required this.timestamp,
    this.product,
  });

  /// Verifica si el escaneo fue exitoso (producto encontrado)
  bool get isSuccess => product != null;

  /// Crear resultado exitoso con producto
  factory ScanResult.success({
    required String code,
    required String codeType,
    required Product product,
  }) {
    return ScanResult(
      code: code,
      codeType: codeType,
      timestamp: DateTime.now(),
      product: product,
    );
  }

  /// Crear resultado fallido (producto no encontrado)
  factory ScanResult.notFound({
    required String code,
    required String codeType,
  }) {
    return ScanResult(
      code: code,
      codeType: codeType,
      timestamp: DateTime.now(),
      product: null,
    );
  }

  /// Copia del resultado con cambios opcionales
  ScanResult copyWith({
    String? code,
    String? codeType,
    DateTime? timestamp,
    Product? product,
  }) {
    return ScanResult(
      code: code ?? this.code,
      codeType: codeType ?? this.codeType,
      timestamp: timestamp ?? this.timestamp,
      product: product ?? this.product,
    );
  }

  /// Crear desde JSON
  factory ScanResult.fromJson(Map<String, dynamic> json) {
    return ScanResult(
      code: json['code'] as String,
      codeType: json['codeType'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      product: json['product'] != null
          ? Product.fromJson(json['product'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'codeType': codeType,
      'timestamp': timestamp.toIso8601String(),
      'product': product?.toJson(),
    };
  }

  @override
  String toString() {
    return 'ScanResult(code: $code, type: $codeType, success: $isSuccess)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScanResult &&
        other.code == code &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode => code.hashCode ^ timestamp.hashCode;
}
