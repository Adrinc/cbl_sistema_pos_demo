import 'package:lector_codigos_barra_demo/models/product.dart';

/// Item individual en una venta (producto + cantidad)
class SaleItem {
  final String id;
  final String productId;
  final Product product;
  int quantity;

  SaleItem({
    required this.id,
    required this.productId,
    required this.product,
    required this.quantity,
  });

  /// Subtotal del item (precio * cantidad)
  double get subtotal => product.price * quantity;

  /// Copia del item con cambios opcionales
  SaleItem copyWith({
    String? id,
    String? productId,
    Product? product,
    int? quantity,
  }) {
    return SaleItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  /// Crear desde JSON
  factory SaleItem.fromJson(Map<String, dynamic> json) {
    return SaleItem(
      id: json['id'] as String,
      productId: json['productId'] as String,
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'product': product.toJson(),
      'quantity': quantity,
    };
  }

  @override
  String toString() {
    return 'SaleItem(id: $id, product: ${product.name}, qty: $quantity, subtotal: $subtotal)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SaleItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
