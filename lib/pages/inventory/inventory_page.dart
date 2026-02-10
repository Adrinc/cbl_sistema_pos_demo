import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

// Widgets
import 'widgets/product_grid.dart';
import 'widgets/product_cards.dart';
import 'widgets/product_form.dart';
import 'widgets/stock_alerts.dart';

/// Gestión de Inventario (Fase 6)
/// Catálogo de productos con búsqueda, filtros y CRUD completo
class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  // Controladores
  final _searchController = TextEditingController();

  // Filtros
  String? _selectedCategory;
  String? _selectedStockStatus; // 'all' | 'low' | 'out'

  // Mostrar alertas
  bool _showAlerts = true;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final inventoryProvider = context.watch<InventoryProvider>();
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    // Aplicar filtros
    final filteredProducts = _applyFilters(inventoryProvider.products);

    return Column(
      children: [
        // Barra de filtros y búsqueda
        Container(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          decoration: BoxDecoration(
            color: theme.surface,
            border: Border(
              bottom: BorderSide(color: theme.border),
            ),
          ),
          child: Column(
            children: [
              // Primera fila: búsqueda + botones
              Row(
                children: [
                  // Campo de búsqueda
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: isMobile
                            ? 'Buscar...'
                            : 'Buscar por código, nombre o marca...',
                        hintStyle: TextStyle(fontSize: isMobile ? 13 : 14),
                        prefixIcon: Icon(Icons.search,
                            color: theme.primary, size: isMobile ? 20 : 24),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(Icons.clear,
                                    color: theme.textSecondary),
                                onPressed: () {
                                  setState(() {
                                    _searchController.clear();
                                  });
                                },
                              )
                            : null,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 12 : 16,
                          vertical: isMobile ? 12 : 12,
                        ),
                      ),
                      onChanged: (value) => setState(() {}),
                    ),
                  ),

                  SizedBox(width: isMobile ? 8 : 12),

                  // Botón de filtros (móvil)
                  if (isMobile)
                    Stack(
                      children: [
                        IconButton(
                          onPressed: () => _showFiltersModal(context),
                          icon: const Icon(Icons.filter_list_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: (_selectedCategory != null ||
                                    _selectedStockStatus != null)
                                ? theme.primary.withOpacity(0.1)
                                : Colors.transparent,
                            foregroundColor: theme.primary,
                          ),
                          tooltip: 'Filtros',
                        ),
                        if (_selectedCategory != null ||
                            _selectedStockStatus != null)
                          Positioned(
                            right: 8,
                            top: 8,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: theme.error,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                ((_selectedCategory != null ? 1 : 0) +
                                        (_selectedStockStatus != null ? 1 : 0))
                                    .toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                  // Botón toggle alertas
                  IconButton(
                    onPressed: () {
                      setState(() => _showAlerts = !_showAlerts);
                    },
                    icon: Icon(
                      _showAlerts
                          ? Icons.notifications_active_rounded
                          : Icons.notifications_off_rounded,
                    ),
                    style: IconButton.styleFrom(
                      foregroundColor:
                          _showAlerts ? theme.warning : theme.textSecondary,
                    ),
                    tooltip:
                        _showAlerts ? 'Ocultar alertas' : 'Mostrar alertas',
                  ),

                  // Botón agregar producto
                  if (isMobile)
                    IconButton(
                      onPressed: () => _showProductForm(context, null),
                      icon: const Icon(Icons.add_rounded),
                      style: IconButton.styleFrom(
                        backgroundColor: theme.primary,
                        foregroundColor: Colors.white,
                      ),
                      tooltip: 'Agregar Producto',
                    )
                  else
                    ElevatedButton.icon(
                      onPressed: () => _showProductForm(context, null),
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('Agregar Producto'),
                    ),
                ],
              ),

              // Segunda fila: filtros (solo desktop)
              if (!isMobile)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Row(
                    children: [
                      // Filtro de categoría
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedCategory,
                          decoration: InputDecoration(
                            labelText: 'Categoría',
                            prefixIcon: Icon(Icons.category_rounded,
                                color: theme.primary),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('Todas las categorías'),
                            ),
                            ...ProductCategories.all.map((category) {
                              return DropdownMenuItem(
                                value: category,
                                child: Text(category),
                              );
                            }),
                          ],
                          onChanged: (value) {
                            setState(() => _selectedCategory = value);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Filtro de estado de stock
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _selectedStockStatus,
                          decoration: InputDecoration(
                            labelText: 'Estado de Stock',
                            prefixIcon: Icon(Icons.inventory_2_outlined,
                                color: theme.warning),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: null,
                              child: Text('Todos los estados'),
                            ),
                            DropdownMenuItem(
                              value: 'low',
                              child: Text('Stock bajo'),
                            ),
                            DropdownMenuItem(
                              value: 'out',
                              child: Text('Agotados'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() => _selectedStockStatus = value);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Contador de resultados
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: theme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border:
                              Border.all(color: theme.primary.withOpacity(0.3)),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.inventory_2_rounded,
                              color: theme.primary,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${filteredProducts.length}',
                              style: TextStyle(
                                color: theme.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),

        // Contenido principal
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.all(isMobile ? 12 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Alertas de stock (si están habilitadas)
                    if (_showAlerts) ...[
                      const StockAlerts(),
                      SizedBox(height: isMobile ? 8 : 20),
                    ],

                    // Grid/Lista de productos
                    if (filteredProducts.isEmpty)
                      _buildEmptyState(theme)
                    else if (isMobile)
                      SizedBox(
                        height: _showAlerts
                            ? constraints.maxHeight - 24
                            : constraints.maxHeight - 24,
                        child: ProductCards(
                          products: filteredProducts,
                          onEdit: (product) =>
                              _showProductForm(context, product),
                          onDelete: (product) =>
                              _confirmDelete(context, product),
                          onTap: (product) =>
                              _showProductDetails(context, product),
                        ),
                      )
                    else
                      SizedBox(
                        height: _showAlerts
                            ? constraints.maxHeight - 180
                            : constraints.maxHeight - 60,
                        child: ProductGrid(
                          products: filteredProducts,
                          onEdit: (product) =>
                              _showProductForm(context, product),
                          onDelete: (product) =>
                              _confirmDelete(context, product),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  /// Mostrar modal de filtros (móvil)
  void _showFiltersModal(BuildContext context) {
    final theme = AppTheme.of(context);
    final inventoryProvider = context.read<InventoryProvider>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Icon(Icons.filter_list_rounded, color: theme.primary, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Filtros de Búsqueda',
                    style: TextStyle(
                      color: theme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close, color: theme.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Filtro de categoría
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: InputDecoration(
                labelText: 'Categoría',
                prefixIcon: Icon(Icons.category_rounded, color: theme.primary),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Todas las categorías'),
                ),
                ...ProductCategories.all.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }),
              ],
              onChanged: (value) {
                setState(() => _selectedCategory = value);
              },
            ),
            const SizedBox(height: 16),

            // Filtro de estado de stock
            DropdownButtonFormField<String>(
              value: _selectedStockStatus,
              decoration: InputDecoration(
                labelText: 'Estado de Stock',
                prefixIcon:
                    Icon(Icons.inventory_2_outlined, color: theme.warning),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              items: const [
                DropdownMenuItem(
                  value: null,
                  child: Text('Todos los estados'),
                ),
                DropdownMenuItem(
                  value: 'low',
                  child: Text('Stock bajo'),
                ),
                DropdownMenuItem(
                  value: 'out',
                  child: Text('Agotados'),
                ),
              ],
              onChanged: (value) {
                setState(() => _selectedStockStatus = value);
              },
            ),
            const SizedBox(height: 20),

            // Información de resultados
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: theme.primary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${_applyFilters(inventoryProvider.products).length} productos encontrados',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Botones
            Row(
              children: [
                if (_selectedCategory != null || _selectedStockStatus != null)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _selectedCategory = null;
                          _selectedStockStatus = null;
                        });
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.clear_all_rounded),
                      label: const Text('Limpiar'),
                    ),
                  ),
                if (_selectedCategory != null || _selectedStockStatus != null)
                  const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Aplicar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Aplicar filtros a la lista de productos
  List<Product> _applyFilters(List<Product> products) {
    var filtered = products;

    // Filtro de búsqueda
    final query = _searchController.text.trim().toLowerCase();
    if (query.isNotEmpty) {
      filtered = filtered.where((p) {
        return p.name.toLowerCase().contains(query) ||
            p.code.toLowerCase().contains(query) ||
            (p.brand?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // Filtro de categoría
    if (_selectedCategory != null) {
      filtered =
          filtered.where((p) => p.category == _selectedCategory).toList();
    }

    // Filtro de estado de stock
    if (_selectedStockStatus == 'low') {
      filtered = filtered.where((p) => p.stock <= 10 && p.stock > 0).toList();
    } else if (_selectedStockStatus == 'out') {
      filtered = filtered.where((p) => p.stock == 0).toList();
    }

    return filtered;
  }

  /// Estado vacío
  Widget _buildEmptyState(AppThemeExtension theme) {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 64,
              color: theme.textDisabled,
            ),
            const SizedBox(height: 16),
            Text(
              'No se encontraron productos',
              style: TextStyle(
                color: theme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Intenta ajustar los filtros de búsqueda',
              style: TextStyle(
                color: theme.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Mostrar formulario de producto (crear/editar)
  void _showProductForm(BuildContext context, Product? product) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => ProductForm(product: product),
    );

    if (result == true && mounted) {
      setState(() {}); // Refrescar vista
    }
  }

  /// Confirmar eliminación de producto
  void _confirmDelete(BuildContext context, Product product) {
    final theme = AppTheme.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: Row(
          children: [
            Icon(Icons.warning_rounded, color: theme.error, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Confirmar Eliminación',
                style: TextStyle(color: theme.textPrimary),
              ),
            ),
          ],
        ),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${product.name}"?\n\nEsta acción no se puede deshacer.',
          style: TextStyle(color: theme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final inventoryProvider = context.read<InventoryProvider>();
              inventoryProvider.deleteProduct(product.id);

              Navigator.of(context).pop();

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: theme.success),
                      const SizedBox(width: 12),
                      const Text('Producto eliminado exitosamente'),
                    ],
                  ),
                  backgroundColor: theme.surface,
                  behavior: SnackBarBehavior.floating,
                ),
              );

              setState(() {}); // Refrescar vista
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.error,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  /// Mostrar detalles del producto
  void _showProductDetails(BuildContext context, Product product) {
    final theme = AppTheme.of(context);

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: theme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Icon(
                      Icons.inventory_2_rounded,
                      color: theme.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Detalle del Producto',
                        style: TextStyle(
                          color: theme.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: Icon(Icons.close, color: theme.textSecondary),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Contenido
                _buildDetailRow('Nombre', product.name, theme),
                if (product.brand != null)
                  _buildDetailRow('Marca', product.brand!, theme),
                _buildDetailRow('Código', product.code, theme),
                _buildDetailRow(
                    'Tipo',
                    product.codeType == 'barcode'
                        ? 'Código de Barras'
                        : 'Código QR',
                    theme),
                _buildDetailRow('Categoría', product.category, theme),
                _buildDetailRow('Precio', moneyFormat(product.price), theme),
                _buildDetailRow(
                    'Stock', '${product.stock} ${product.unit}', theme),
                if (product.description != null)
                  _buildDetailRow('Descripción', product.description!, theme),

                const SizedBox(height: 24),

                // Botones
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        _showProductForm(context, product);
                      },
                      icon: const Icon(Icons.edit_rounded),
                      label: const Text('Editar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Fila de detalle
  Widget _buildDetailRow(String label, String value, AppThemeExtension theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: theme.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: theme.textPrimary,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
