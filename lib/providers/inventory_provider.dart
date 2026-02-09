import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/data/mock_data.dart';

/// Provider para gestión de inventario / catálogo de productos
class InventoryProvider extends ChangeNotifier {
  late List<Product> _products;
  final _uuid = const Uuid();

  InventoryProvider() {
    // Inicializar con productos del mock data
    _products = List.from(MockData.products);
  }

  List<Product> get products => List.unmodifiable(_products);
  int get productCount => _products.length;

  /// Obtener productos por categoría
  List<Product> getProductsByCategory(String category) {
    return _products.where((p) => p.category == category).toList();
  }

  /// Buscar productos por código
  Product? findByCode(String code) {
    try {
      return _products.firstWhere((p) => p.code == code);
    } catch (e) {
      return null;
    }
  }

  /// Buscar productos por nombre (parcial)
  List<Product> searchByName(String query) {
    if (query.isEmpty) return _products;

    final lowerQuery = query.toLowerCase();
    return _products
        .where((p) => p.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  /// Buscar productos por múltiples criterios
  List<Product> search({
    String? query,
    String? category,
    bool? lowStock,
    bool? outOfStock,
  }) {
    var results = _products;

    // Filtrar por query
    if (query != null && query.isNotEmpty) {
      final lowerQuery = query.toLowerCase();
      results = results
          .where((p) =>
              p.name.toLowerCase().contains(lowerQuery) ||
              p.code.toLowerCase().contains(lowerQuery) ||
              (p.brand?.toLowerCase().contains(lowerQuery) ?? false))
          .toList();
    }

    // Filtrar por categoría
    if (category != null && category.isNotEmpty) {
      results = results.where((p) => p.category == category).toList();
    }

    // Filtrar por stock bajo
    if (lowStock == true) {
      results = results.where((p) => p.stock <= 10 && p.stock > 0).toList();
    }

    // Filtrar por agotado
    if (outOfStock == true) {
      results = results.where((p) => p.stock == 0).toList();
    }

    return results;
  }

  /// Agregar nuevo producto
  void addProduct(Product product) {
    // Verificar que no exista código duplicado
    if (findByCode(product.code) != null) {
      throw Exception('Ya existe un producto con el código ${product.code}');
    }

    _products.add(product);
    notifyListeners();
  }

  /// Actualizar producto existente
  void updateProduct(Product updatedProduct) {
    final index = _products.indexWhere((p) => p.id == updatedProduct.id);

    if (index != -1) {
      // Verificar código duplicado (excepto el mismo producto)
      final existingWithCode = findByCode(updatedProduct.code);
      if (existingWithCode != null &&
          existingWithCode.id != updatedProduct.id) {
        throw Exception(
          'Ya existe otro producto con el código ${updatedProduct.code}',
        );
      }

      _products[index] = updatedProduct;
      notifyListeners();
    }
  }

  /// Eliminar producto
  void deleteProduct(String productId) {
    _products.removeWhere((p) => p.id == productId);
    notifyListeners();
  }

  /// Actualizar stock de un producto
  void updateStock(String productId, int newStock) {
    final index = _products.indexWhere((p) => p.id == productId);

    if (index != -1) {
      _products[index] = _products[index].copyWith(stock: newStock);
      notifyListeners();
    }
  }

  /// Reducir stock (por venta)
  void reduceStock(String productId, int quantity) {
    final index = _products.indexWhere((p) => p.id == productId);

    if (index != -1) {
      final currentStock = _products[index].stock;
      final newStock = (currentStock - quantity).clamp(0, double.infinity).toInt();
      _products[index] = _products[index].copyWith(stock: newStock);
      notifyListeners();
    }
  }

  /// Obtener producto por ID
  Product? getProductById(String productId) {
    try {
      return _products.firstWhere((p) => p.id == productId);
    } catch (e) {
      return null;
    }
  }

  /// Obtener productos con stock bajo
  List<Product> getLowStockProducts() {
    return MockData.getLowStockProducts();
  }

  /// Obtener productos agotados
  List<Product> getOutOfStockProducts() {
    return MockData.getOutOfStockProducts();
  }

  /// Recargar productos desde mock data
  void refreshProducts() {
    _products = List.from(MockData.products);
    notifyListeners();
  }
}
