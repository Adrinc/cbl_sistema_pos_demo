import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';

/// Grid de productos usando PlutoGrid (Desktop)
/// Columnas: Código | Producto | Categoría | Precio | Stock | Estado | Acciones
class ProductGrid extends StatefulWidget {
  final List<Product> products;
  final Function(Product) onEdit;
  final Function(Product) onDelete;

  const ProductGrid({
    super.key,
    required this.products,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<ProductGrid> createState() => _ProductGridState();
}

class _ProductGridState extends State<ProductGrid> {
  late final PlutoGridStateManager stateManager;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final themeMode = context.watch<ThemeProvider>().themeMode;

    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: PlutoGrid(
          key: ValueKey('product-grid-$themeMode'),
          columns: _buildColumns(theme),
          rows: [],
          onLoaded: (PlutoGridOnLoadedEvent event) {
            stateManager = event.stateManager;
            _loadProducts();
          },
          configuration: PlutoGridConfiguration(
            style: PlutoGridStyleConfig(
              gridBackgroundColor: theme.surface,
              activatedColor: theme.primary.withOpacity(0.1),
              activatedBorderColor: theme.primary,
              borderColor: theme.border,
              gridBorderColor: theme.border,
              rowColor: theme.surface,
              cellTextStyle: TextStyle(color: theme.textPrimary, fontSize: 14),
              columnTextStyle: TextStyle(
                color: theme.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              columnFilterHeight: 0,
              enableColumnBorderVertical: true,
              enableColumnBorderHorizontal: true,
              enableCellBorderVertical: true,
              enableCellBorderHorizontal: true,
              oddRowColor: theme.background,
              evenRowColor: theme.surface,
              rowHeight: 75,
            ),
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.scale,
              resizeMode: PlutoResizeMode.normal,
            ),
          ),
          createFooter: (stateManager) {
            return PlutoLazyPagination(
              initialPage: 1,
              initialFetch: true,
              fetchWithSorting: true,
              fetchWithFiltering: true,
              pageSizeToMove: 15,
              fetch: (PlutoLazyPaginationRequest request) async {
                final List<PlutoRow> rows = _buildRows(theme);
                return PlutoLazyPaginationResponse(
                  totalPage: (rows.length / 15).ceil(),
                  rows: rows,
                );
              },
              stateManager: stateManager,
            );
          },
        ),
      ),
    );
  }

  /// Construir columnas del grid
  List<PlutoColumn> _buildColumns(AppThemeExtension theme) {
    return [
      // Código
      PlutoColumn(
        title: 'Código',
        field: 'code',
        type: PlutoColumnType.text(),
        width: 140,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final product =
              rendererContext.row.cells['product']?.value as Product;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(
                  product.codeType == 'barcode'
                      ? Icons.barcode_reader
                      : Icons.qr_code_2_rounded,
                  size: 18,
                  color: theme.textSecondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    product.code,
                    style: TextStyle(
                      color: theme.textPrimary,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      // Producto (Nombre + Marca)
      PlutoColumn(
        title: 'Producto',
        field: 'name',
        type: PlutoColumnType.text(),
        width: 280,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final product =
              rendererContext.row.cells['product']?.value as Product;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (product.brand != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    product.brand!,
                    style: TextStyle(
                      color: theme.textSecondary,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          );
        },
      ),
      // Categoría
      PlutoColumn(
        title: 'Categoría',
        field: 'category',
        type: PlutoColumnType.text(),
        width: 140,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final category = rendererContext.cell.value as String;
          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.primary.withOpacity(0.3)),
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: theme.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        },
      ),
      // Precio
      PlutoColumn(
        title: 'Precio',
        field: 'price',
        type: PlutoColumnType.number(format: '\$ #,###.##'),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final price = rendererContext.cell.value as double;
          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                moneyFormat(price),
                style: TextStyle(
                  color: theme.success,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          );
        },
      ),
      // Stock
      PlutoColumn(
        title: 'Stock',
        field: 'stock',
        type: PlutoColumnType.number(),
        width: 100,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final stock = rendererContext.cell.value as int;
          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            child: Text(
              stock.toString(),
              style: TextStyle(
                color: theme.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          );
        },
      ),
      // Estado
      PlutoColumn(
        title: 'Estado',
        field: 'status',
        type: PlutoColumnType.text(),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final stock = rendererContext.row.cells['stock']?.value as int;

          Color statusColor;
          String statusLabel;
          IconData statusIcon;

          if (stock > 10) {
            statusColor = theme.success;
            statusLabel = 'OK';
            statusIcon = Icons.check_circle_rounded;
          } else if (stock > 0) {
            statusColor = theme.warning;
            statusLabel = 'Bajo';
            statusIcon = Icons.warning_rounded;
          } else {
            statusColor = theme.error;
            statusLabel = 'Agotado';
            statusIcon = Icons.cancel_rounded;
          }

          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: statusColor, width: 1.5),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    statusIcon,
                    size: 16,
                    color: statusColor,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    statusLabel,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      // Acciones
      PlutoColumn(
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 140,
        enableEditingMode: false,
        enableSorting: false,
        renderer: (rendererContext) {
          final product =
              rendererContext.row.cells['product']?.value as Product;

          return Container(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Editar
                Tooltip(
                  message: 'Editar producto',
                  child: InkWell(
                    onTap: () => widget.onEdit(product),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.edit_rounded,
                        size: 18,
                        color: theme.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Eliminar
                Tooltip(
                  message: 'Eliminar producto',
                  child: InkWell(
                    onTap: () => widget.onDelete(product),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.delete_rounded,
                        size: 18,
                        color: theme.error,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ];
  }

  /// Construir filas con los productos
  List<PlutoRow> _buildRows(AppThemeExtension theme) {
    return widget.products.map((product) {
      return PlutoRow(
        cells: {
          'code': PlutoCell(value: product.code),
          'name': PlutoCell(value: product.name),
          'category': PlutoCell(value: product.category),
          'price': PlutoCell(value: product.price),
          'stock': PlutoCell(value: product.stock),
          'status': PlutoCell(
              value: product.stock > 10
                  ? 'OK'
                  : product.stock > 0
                      ? 'Bajo'
                      : 'Agotado'),
          'actions': PlutoCell(value: ''),
          'product':
              PlutoCell(value: product), // Referencia completa al producto
        },
      );
    }).toList();
  }

  /// Cargar productos en el grid
  void _loadProducts() {
    stateManager.removeAllRows();
    final theme = AppTheme.of(context);
    final rows = _buildRows(theme);
    stateManager.appendRows(rows);
  }
}
