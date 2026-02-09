import 'package:lector_codigos_barra_demo/models/sale_item.dart';

/// Venta completada en el sistema POS
class Sale {
  final String id;
  final DateTime date;
  final List<SaleItem> items;
  final double subtotal;
  final double tax; // IVA (16%)
  final double total;
  final String cashier; // Nombre del cajero (simulado)
  final String status; // 'completed' | 'cancelled'
  final int itemCount; // Total de items

  Sale({
    required this.id,
    required this.date,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.total,
    required this.cashier,
    required this.status,
    required this.itemCount,
  });

  /// Crear venta desde lista de items
  factory Sale.fromItems({
    required String id,
    required List<SaleItem> items,
    required String cashier,
    double taxRate = 0.16, // 16% IVA
  }) {
    final subtotal = items.fold<double>(
      0,
      (sum, item) => sum + item.subtotal,
    );
    final tax = subtotal * taxRate;
    final total = subtotal + tax;
    final itemCount = items.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );

    return Sale(
      id: id,
      date: DateTime.now(),
      items: items,
      subtotal: subtotal,
      tax: tax,
      total: total,
      cashier: cashier,
      status: 'completed',
      itemCount: itemCount,
    );
  }

  /// Copia de la venta con cambios opcionales
  Sale copyWith({
    String? id,
    DateTime? date,
    List<SaleItem>? items,
    double? subtotal,
    double? tax,
    double? total,
    String? cashier,
    String? status,
    int? itemCount,
  }) {
    return Sale(
      id: id ?? this.id,
      date: date ?? this.date,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      cashier: cashier ?? this.cashier,
      status: status ?? this.status,
      itemCount: itemCount ?? this.itemCount,
    );
  }

  /// Crear desde JSON
  factory Sale.fromJson(Map<String, dynamic> json) {
    return Sale(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      items: (json['items'] as List)
          .map((item) => SaleItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      tax: (json['tax'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      cashier: json['cashier'] as String,
      status: json['status'] as String,
      itemCount: json['itemCount'] as int,
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'tax': tax,
      'total': total,
      'cashier': cashier,
      'status': status,
      'itemCount': itemCount,
    };
  }

  @override
  String toString() {
    return 'Sale(id: $id, date: $date, items: ${items.length}, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Sale && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
