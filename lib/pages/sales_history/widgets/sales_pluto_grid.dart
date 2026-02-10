import 'package:flutter/material.dart';
import 'package:pluto_grid/pluto_grid.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';
import 'package:lector_codigos_barra_demo/functions/date_format.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';

/// Grid de historial de ventas usando PlutoGrid (Desktop)
/// Columnas: # Ticket | Fecha | Hora | # Productos | Subtotal | IVA | Total | Cajero | Acciones
class SalesPlutoGrid extends StatefulWidget {
  final List<Sale> sales;
  final Function(Sale) onViewDetails;

  const SalesPlutoGrid({
    super.key,
    required this.sales,
    required this.onViewDetails,
  });

  @override
  State<SalesPlutoGrid> createState() => _SalesPlutoGridState();
}

class _SalesPlutoGridState extends State<SalesPlutoGrid> {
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
          key: ValueKey('sales-grid-$themeMode'),
          columns: _buildColumns(theme),
          rows: [],
          onLoaded: (PlutoGridOnLoadedEvent event) {
            stateManager = event.stateManager;
            _loadSales();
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
              rowHeight: 70,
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
      // # Ticket (ID corto)
      PlutoColumn(
        title: '# Ticket',
        field: 'ticket_id',
        type: PlutoColumnType.text(),
        width: 100,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final sale = rendererContext.row.cells['sale']?.value as Sale;
          final shortId = sale.id.substring(sale.id.length - 8).toUpperCase();
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              '#$shortId',
              style: TextStyle(
                color: theme.primary,
                fontWeight: FontWeight.w700,
                fontSize: 13,
                fontFamily: 'monospace',
              ),
            ),
          );
        },
      ),

      // Fecha
      PlutoColumn(
        title: 'Fecha',
        field: 'date',
        type: PlutoColumnType.text(),
        width: 160,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final sale = rendererContext.row.cells['sale']?.value as Sale;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 16,
                  color: theme.textSecondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    dateFormat(sale.date),
                    style: TextStyle(
                      color: theme.textPrimary,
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

      // Hora
      PlutoColumn(
        title: 'Hora',
        field: 'time',
        type: PlutoColumnType.text(),
        width: 100,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final sale = rendererContext.row.cells['sale']?.value as Sale;
          final hour = sale.date.hour.toString().padLeft(2, '0');
          final minute = sale.date.minute.toString().padLeft(2, '0');
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  size: 16,
                  color: theme.textSecondary,
                ),
                const SizedBox(width: 6),
                Text(
                  '$hour:$minute',
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 13,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          );
        },
      ),

      // # Productos
      PlutoColumn(
        title: '# Productos',
        field: 'item_count',
        type: PlutoColumnType.number(),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final itemCount = rendererContext.cell.value as int;
          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.accent.withOpacity(0.3)),
              ),
              child: Text(
                itemCount.toString(),
                style: TextStyle(
                  color: theme.accent,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),

      // Subtotal
      PlutoColumn(
        title: 'Subtotal',
        field: 'subtotal',
        type: PlutoColumnType.number(format: '\$ #,###.##'),
        width: 120,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final subtotal = rendererContext.cell.value as double;
          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.centerRight,
            child: Text(
              moneyFormat(subtotal),
              style: TextStyle(
                color: theme.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          );
        },
      ),

      // IVA (16%)
      PlutoColumn(
        title: 'IVA',
        field: 'tax',
        type: PlutoColumnType.number(format: '\$ #,###.##'),
        width: 100,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final tax = rendererContext.cell.value as double;
          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.centerRight,
            child: Text(
              moneyFormat(tax),
              style: TextStyle(
                color: theme.textSecondary,
                fontSize: 13,
              ),
            ),
          );
        },
      ),

      // Total
      PlutoColumn(
        title: 'Total',
        field: 'total',
        type: PlutoColumnType.number(format: '\$ #,###.##'),
        width: 140,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final total = rendererContext.cell.value as double;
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
                moneyFormat(total),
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

      // Cajero
      PlutoColumn(
        title: 'Cajero',
        field: 'cashier',
        type: PlutoColumnType.text(),
        width: 140,
        enableEditingMode: false,
        renderer: (rendererContext) {
          final cashier = rendererContext.cell.value as String;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(
                  Icons.person_rounded,
                  size: 16,
                  color: theme.textSecondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    cashier,
                    style: TextStyle(
                      color: theme.textPrimary,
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

      // Acciones
      PlutoColumn(
        title: 'Acciones',
        field: 'actions',
        type: PlutoColumnType.text(),
        width: 100,
        enableEditingMode: false,
        enableSorting: false,
        renderer: (rendererContext) {
          final sale = rendererContext.row.cells['sale']?.value as Sale;

          return Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            child: Tooltip(
              message: 'Ver detalles',
              child: InkWell(
                onTap: () => widget.onViewDetails(sale),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.visibility_rounded,
                    size: 18,
                    color: theme.primary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    ];
  }

  /// Construir filas con las ventas
  List<PlutoRow> _buildRows(AppThemeExtension theme) {
    return widget.sales.map((sale) {
      return PlutoRow(
        cells: {
          'ticket_id': PlutoCell(value: sale.id),
          'date': PlutoCell(value: dateFormat(sale.date)),
          'time': PlutoCell(value: '${sale.date.hour}:${sale.date.minute}'),
          'item_count': PlutoCell(value: sale.itemCount),
          'subtotal': PlutoCell(value: sale.subtotal),
          'tax': PlutoCell(value: sale.tax),
          'total': PlutoCell(value: sale.total),
          'cashier': PlutoCell(value: sale.cashier),
          'actions': PlutoCell(value: ''),
          'sale': PlutoCell(value: sale), // Referencia completa a la venta
        },
      );
    }).toList();
  }

  /// Cargar ventas en el grid
  void _loadSales() {
    stateManager.removeAllRows();
    final theme = AppTheme.of(context);
    final rows = _buildRows(theme);
    stateManager.appendRows(rows);
  }
}
