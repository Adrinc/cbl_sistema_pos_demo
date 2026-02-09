import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Provider para gestión del carrito / venta actual
class CartProvider extends ChangeNotifier {
  final List<SaleItem> _items = [];
  final _uuid = const Uuid();

  List<SaleItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  int get totalUnits => _items.fold(0, (sum, item) => sum + item.quantity);

  /// Subtotal (sin IVA)
  double get subtotal {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  /// IVA (16%)
  double get tax {
    return subtotal * PosConfig.taxRate;
  }

  /// Total con IVA
  double get total {
    return subtotal + tax;
  }

  /// Verificar si el carrito está vacío
  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;

  /// Agregar producto al carrito
  void addProduct(Product product, {int quantity = 1}) {
    // Buscar si ya existe
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex != -1) {
      // Incrementar cantidad
      _items[existingIndex].quantity += quantity;
    } else {
      // Agregar nuevo item
      final item = SaleItem(
        id: _uuid.v4(),
        productId: product.id,
        product: product,
        quantity: quantity,
      );
      _items.add(item);
    }

    notifyListeners();
  }

  /// Actualizar cantidad de un item
  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }

    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      _items[index].quantity = newQuantity;
      notifyListeners();
    }
  }

  /// Incrementar cantidad de un item
  void incrementQuantity(String itemId) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  /// Decrementar cantidad de un item
  void decrementQuantity(String itemId) {
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index != -1) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
        notifyListeners();
      } else {
        removeItem(itemId);
      }
    }
  }

  /// Eliminar un item del carrito
  void removeItem(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
    notifyListeners();
  }

  /// Vaciar carrito completamente
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  /// Obtener item por ID
  SaleItem? getItemById(String itemId) {
    try {
      return _items.firstWhere((item) => item.id == itemId);
    } catch (e) {
      return null;
    }
  }

  /// Verificar si un producto está en el carrito
  bool hasProduct(String productId) {
    return _items.any((item) => item.product.id == productId);
  }

  /// Obtener cantidad de un producto específico
  int getProductQuantity(String productId) {
    try {
      final item = _items.firstWhere(
        (item) => item.product.id == productId,
      );
      return item.quantity;
    } catch (e) {
      return 0;
    }
  }
}
