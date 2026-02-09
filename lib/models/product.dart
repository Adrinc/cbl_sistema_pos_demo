/// Modelo de Producto para el sistema POS
class Product {
  final String id;
  final String code; // Código de barras o QR (único)
  final String name;
  final String category; // Categoría: Bebidas, Snacks, etc.
  final double price;
  final int stock;
  final String? imageUrl; // URL opcional a assets/images/products/
  final String codeType; // 'barcode' | 'qr'
  final String? description;
  final String? brand;
  final String unit; // Unidad: 'pza', 'kg', 'lt', 'paq'

  Product({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    this.imageUrl,
    required this.codeType,
    this.description,
    this.brand,
    required this.unit,
  });

  /// Copia del producto con cambios opcionales
  Product copyWith({
    String? id,
    String? code,
    String? name,
    String? category,
    double? price,
    int? stock,
    String? imageUrl,
    String? codeType,
    String? description,
    String? brand,
    String? unit,
  }) {
    return Product(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      imageUrl: imageUrl ?? this.imageUrl,
      codeType: codeType ?? this.codeType,
      description: description ?? this.description,
      brand: brand ?? this.brand,
      unit: unit ?? this.unit,
    );
  }

  /// Crear desde JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      stock: json['stock'] as int,
      imageUrl: json['imageUrl'] as String?,
      codeType: json['codeType'] as String,
      description: json['description'] as String?,
      brand: json['brand'] as String?,
      unit: json['unit'] as String,
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'code': code,
      'name': name,
      'category': category,
      'price': price,
      'stock': stock,
      'imageUrl': imageUrl,
      'codeType': codeType,
      'description': description,
      'brand': brand,
      'unit': unit,
    };
  }

  @override
  String toString() {
    return 'Product(id: $id, name: $name, code: $code, price: $price, stock: $stock)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
