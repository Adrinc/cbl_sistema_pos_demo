import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/data/mock_data.dart';

/// Provider para gestión del historial de ventas
class SalesHistoryProvider extends ChangeNotifier {
  late List<Sale> _sales;
  final _uuid = const Uuid();

  SalesHistoryProvider() {
    // Inicializar con ventas del mock data
    _sales = List.from(MockData.salesHistory);
  }

  List<Sale> get sales => List.unmodifiable(_sales);
  int get salesCount => _sales.length;

  /// Agregar una nueva venta al historial
  void addSale(Sale sale) {
    _sales.insert(0, sale); // Agregar al inicio (más reciente)
    notifyListeners();
  }

  /// Crear y agregar venta desde items del carrito
  Sale createSaleFromCart({
    required List<SaleItem> items,
    required String cashier,
  }) {
    final sale = Sale.fromItems(
      id: _uuid.v4(),
      items: items,
      cashier: cashier,
    );

    addSale(sale);
    return sale;
  }

  /// Obtener venta por ID
  Sale? getSaleById(String saleId) {
    try {
      return _sales.firstWhere((s) => s.id == saleId);
    } catch (e) {
      return null;
    }
  }

  /// Filtrar ventas por rango de fechas
  List<Sale> getSalesByDateRange(DateTime start, DateTime end) {
    return _sales
        .where((sale) =>
            sale.date.isAfter(start.subtract(const Duration(days: 1))) &&
            sale.date.isBefore(end.add(const Duration(days: 1))))
        .toList();
  }

  /// Obtener ventas del día actual
  List<Sale> getTodaySales() {
    final now = DateTime.now();
    return _sales
        .where((sale) =>
            sale.date.year == now.year &&
            sale.date.month == now.month &&
            sale.date.day == now.day)
        .toList();
  }

  /// Obtener ventas de un cajero específico
  List<Sale> getSalesByCashier(String cashier) {
    return _sales.where((s) => s.cashier == cashier).toList();
  }

  /// Calcular total de ventas del día
  double getTodayTotalSales() {
    return getTodaySales().fold(0.0, (sum, sale) => sum + sale.total);
  }

  /// Calcular total de productos vendidos hoy
  int getTodayProductsSold() {
    return getTodaySales().fold(0, (sum, sale) => sum + sale.itemCount);
  }

  /// Calcular promedio de ticket
  double getAverageTicket({List<Sale>? salesList}) {
    final targetSales = salesList ?? _sales;
    if (targetSales.isEmpty) return 0.0;

    final total =
        targetSales.fold<double>(0.0, (sum, sale) => sum + sale.total);
    return total / targetSales.length;
  }

  /// Obtener categoría más vendida
  String getTopCategory({List<Sale>? salesList}) {
    final targetSales = salesList ?? _sales;
    final Map<String, int> categoryCount = {};

    for (final sale in targetSales) {
      for (final item in sale.items) {
        final category = item.product.category;
        categoryCount[category] = (categoryCount[category] ?? 0) + item.quantity;
      }
    }

    if (categoryCount.isEmpty) return 'Bebidas';

    return categoryCount.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  /// Obtener productos más vendidos
  List<Map<String, dynamic>> getTopProducts({
    int limit = 10,
    List<Sale>? salesList,
  }) {
    final targetSales = salesList ?? _sales;
    final Map<String, int> productSales = {};

    for (final sale in targetSales) {
      for (final item in sale.items) {
        final productId = item.product.id;
        productSales[productId] =
            (productSales[productId] ?? 0) + item.quantity;
      }
    }

    final sortedProducts = productSales.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sortedProducts.take(limit).map((entry) {
      // Buscar producto en las ventas
      Product? product;
      for (final sale in targetSales) {
        try {
          product = sale.items
              .firstWhere((item) => item.product.id == entry.key)
              .product;
          break;
        } catch (e) {
          continue;
        }
      }

      return {
        'product': product,
        'quantity': entry.value,
      };
    }).toList();
  }

  /// Obtener ventas por hora del día
  Map<int, double> getSalesByHour({List<Sale>? salesList}) {
    final targetSales = salesList ?? _sales;
    final Map<int, double> salesByHour = {};

    for (final sale in targetSales) {
      final hour = sale.date.hour;
      salesByHour[hour] = (salesByHour[hour] ?? 0.0) + sale.total;
    }

    return salesByHour;
  }

  /// Obtener ventas por día (últimos N días)
  Map<DateTime, double> getSalesByDay({int days = 30}) {
    final Map<DateTime, double> salesByDay = {};
    final now = DateTime.now();

    for (final sale in _sales) {
      final daysDiff = now.difference(sale.date).inDays;
      if (daysDiff <= days) {
        final date = DateTime(
          sale.date.year,
          sale.date.month,
          sale.date.day,
        );
        salesByDay[date] = (salesByDay[date] ?? 0.0) + sale.total;
      }
    }

    return salesByDay;
  }

  /// Obtener ventas por categoría
  Map<String, double> getSalesByCategory({List<Sale>? salesList}) {
    final targetSales = salesList ?? _sales;
    final Map<String, double> salesByCategory = {};

    for (final sale in targetSales) {
      for (final item in sale.items) {
        final category = item.product.category;
        salesByCategory[category] =
            (salesByCategory[category] ?? 0.0) + item.subtotal;
      }
    }

    return salesByCategory;
  }

  /// Recargar ventas desde mock data
  void refreshSales() {
    _sales = List.from(MockData.salesHistory);
    notifyListeners();
  }
}
