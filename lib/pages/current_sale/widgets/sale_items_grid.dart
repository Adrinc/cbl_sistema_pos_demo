import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// PlutoGrid para items del carrito (Desktop)
class SaleItemsGrid extends StatefulWidget {
  const SaleItemsGrid({super.key});

  @override
  State<SaleItemsGrid> createState() => _SaleItemsGridState();
}

class _SaleItemsGridState extends State<SaleItemsGrid> {
  PlutoGridStateManager? _stateManager;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final cartProvider = context.watch<CartProvider>();

    // Definir columnas
    final columns = [
      PlutoColumn(
        title: 'Producto',
        field: 'product',
        type: PlutoColumnType.text(),
        width: 200,
        minWidth: 150,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final saleItem = rendererContext.row.cells['item']?.value as SaleItem;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  saleItem.product.name,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  saleItem.product.category,
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Código',
        field: 'code',
        type: PlutoColumnType.text(),
        width: 140,
        minWidth: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final code = rendererContext.cell.value as String;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerLeft,
            child: Text(
              code,
              style: TextStyle(
                color: theme.textSecondary,
                fontFamily: 'monospace',
                fontSize: 12,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Precio Unit.',
        field: 'price',
        type: PlutoColumnType.number(format: '\$ #,###.00 USD'),
        width: 130,
        minWidth: 110,
        enableEditingMode: false,
        textAlign: PlutoColumnTextAlign.right,
        renderer: (rendererContext) {
          final price = rendererContext.cell.value as double;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            alignment: Alignment.centerRight,
            child: Text(
              moneyFormat(price),
              style: TextStyle(
                color: theme.textPrimary,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Cantidad',
        field: 'quantity',
        type: PlutoColumnType.number(),
        width: 100,
        minWidth: 80,
        enableEditingMode: true,
        textAlign: PlutoColumnTextAlign.center,
        renderer: (rendererContext) {
          final saleItem = rendererContext.row.cells['item']?.value as SaleItem;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.remove_circle_outline, size: 18),
                  color: theme.error,
                  onPressed: () {
                    cartProvider.decrementQuantity(saleItem.id);
                    _refreshGrid(cartProvider);
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  iconSize: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  '${saleItem.quantity}',
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(Icons.add_circle_outline, size: 18),
                  color: theme.success,
                  onPressed: () {
                    cartProvider.incrementQuantity(saleItem.id);
                    _refreshGrid(cartProvider);
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  iconSize: 18,
                ),
              ],
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Subtotal',
        field: 'subtotal',
        type: PlutoColumnType.number(format: '\$ #,###.00 USD'),
        width: 130,
        minWidth: 110,
        enableEditingMode: false,
        textAlign: PlutoColumnTextAlign.right,
        renderer: (rendererContext) {
          final subtotal = rendererContext.cell.value as double;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: theme.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            alignment: Alignment.centerRight,
            child: Text(
              moneyFormat(subtotal),
              style: TextStyle(
                color: theme.success,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
          );
        },
      ),
      PlutoColumn(
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 80,
        minWidth: 80,
        frozen: PlutoColumnFrozen.end,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final saleItem = rendererContext.row.cells['item']?.value as SaleItem;
          return Center(
            child: IconButton(
              icon: Icon(Icons.delete_outline_rounded, size: 20),
              color: theme.error,
              onPressed: () => _confirmDelete(context, saleItem, cartProvider),
              tooltip: 'Eliminar',
            ),
          );
        },
      ),
    ];

    // Convertir items del carrito a filas
    final rows = cartProvider.items.map((item) {
      return PlutoRow(
        cells: {
          'product': PlutoCell(value: item.product.name),
          'code': PlutoCell(value: item.product.code),
          'price': PlutoCell(value: item.product.price),
          'quantity': PlutoCell(value: item.quantity),
          'subtotal': PlutoCell(value: item.subtotal),
          'actions': PlutoCell(value: ''),
          'item': PlutoCell(value: item), // Store full item for reference
        },
      );
    }).toList();

    return Container(
      height: 500,
      key: ValueKey(
          'cart_${cartProvider.items.length}_${cartProvider.items.map((e) => e.id).join('_')}'),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: PlutoGrid(
          columns: columns,
          rows: rows,
          onLoaded: (PlutoGridOnLoadedEvent event) {
            _stateManager = event.stateManager;
          },
          configuration: PlutoGridConfiguration(
            style: PlutoGridStyleConfig(
              gridBackgroundColor: theme.surface,
              rowColor: theme.surface,
              activatedColor: theme.primary.withValues(alpha: 0.1),
              checkedColor: theme.secondary.withValues(alpha: 0.1),
              cellTextStyle: TextStyle(color: theme.textPrimary, fontSize: 13),
              columnTextStyle: TextStyle(
                color: theme.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              gridBorderColor: theme.border,
              borderColor: theme.border,
              activatedBorderColor: theme.primary,
              inactivatedBorderColor: theme.border,
              iconColor: theme.textSecondary,
              disabledIconColor: theme.textDisabled,
              menuBackgroundColor: theme.surface,
              gridBorderRadius: BorderRadius.circular(12),
              evenRowColor: theme.background,
              oddRowColor: theme.surface,
              rowHeight: 75,
            ),
            columnSize: const PlutoGridColumnSizeConfig(
              autoSizeMode: PlutoAutoSizeMode.scale,
              resizeMode: PlutoResizeMode.normal,
            ),
          ),
        ),
      ),
    );
  }

  void _refreshGrid(CartProvider cartProvider) {
    if (_stateManager == null) return;

    // Reconstruir filas
    final rows = cartProvider.items.map((item) {
      return PlutoRow(
        cells: {
          'product': PlutoCell(value: item.product.name),
          'code': PlutoCell(value: item.product.code),
          'price': PlutoCell(value: item.product.price),
          'quantity': PlutoCell(value: item.quantity),
          'subtotal': PlutoCell(value: item.subtotal),
          'actions': PlutoCell(value: ''),
          'item': PlutoCell(value: item),
        },
      );
    }).toList();

    _stateManager!.removeAllRows();
    _stateManager!.appendRows(rows);
  }

  Future<void> _confirmDelete(
    BuildContext context,
    SaleItem item,
    CartProvider cartProvider,
  ) async {
    final theme = AppTheme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Eliminar Producto'),
          content: Text('¿Eliminar ${item.product.name} del carrito?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.error,
                foregroundColor: Colors.white,
              ),
              child: const Text('Eliminar'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      cartProvider.removeItem(item.id);
      _refreshGrid(cartProvider);
    }
  }
}
