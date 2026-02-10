import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/providers.dart';
import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/functions/money_format.dart';
import 'package:lector_codigos_barra_demo/functions/date_format.dart';

// Widgets
import 'widgets/sales_pluto_grid.dart';
import 'widgets/sale_detail_dialog.dart';
import 'widgets/sales_filters.dart';

/// Historial de Ventas (Fase 7)
/// Consulta de ventas completadas con filtros y detalles
class SalesHistoryPage extends StatefulWidget {
  const SalesHistoryPage({super.key});

  @override
  State<SalesHistoryPage> createState() => _SalesHistoryPageState();
}

class _SalesHistoryPageState extends State<SalesHistoryPage> {
  // Controladores
  final _searchController = TextEditingController();

  // Filtros
  DateTimeRange? _dateRange;
  String? _selectedCashier;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.watch<SalesHistoryProvider>();
    final isMobile = MediaQuery.of(context).size.width < mobileSize;

    // Aplicar filtros
    final filteredSales = _applyFilters(salesHistoryProvider.sales);

    // Obtener lista única de cajeros
    final availableCashiers =
        salesHistoryProvider.sales.map((s) => s.cashier).toSet().toList();
    availableCashiers.sort();

    return Column(
      children: [
        // Barra de búsqueda y filtros
        Container(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          decoration: BoxDecoration(
            color: theme.surface,
            border: Border(
              bottom: BorderSide(color: theme.border),
            ),
          ),
          child: Row(
            children: [
              // Campo de búsqueda
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText:
                        isMobile ? 'Buscar...' : 'Buscar por # de ticket...',
                    hintStyle: TextStyle(fontSize: isMobile ? 13 : 14),
                    prefixIcon: Icon(Icons.search,
                        color: theme.primary, size: isMobile ? 20 : 24),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear, color: theme.textSecondary),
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
                        backgroundColor:
                            (_dateRange != null || _selectedCashier != null)
                                ? theme.primary.withOpacity(0.1)
                                : Colors.transparent,
                        foregroundColor: theme.primary,
                      ),
                      tooltip: 'Filtros',
                    ),
                    if (_dateRange != null || _selectedCashier != null)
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
                            ((_dateRange != null ? 1 : 0) +
                                    (_selectedCashier != null ? 1 : 0))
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
            ],
          ),
        ),

        // Filtros desktop
        if (!isMobile)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.surface,
              border: Border(
                bottom: BorderSide(color: theme.border),
              ),
            ),
            child: Row(
              children: [
                // Rango de fechas
                Expanded(
                  child: InkWell(
                    onTap: () => _pickDateRange(context),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: theme.surface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: theme.border),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.date_range_rounded,
                            color: theme.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rango de Fechas',
                                  style: TextStyle(
                                    color: theme.textSecondary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _dateRange != null
                                      ? '${dateFormat(_dateRange!.start)} - ${dateFormat(_dateRange!.end)}'
                                      : 'Todas las fechas',
                                  style: TextStyle(
                                    color: theme.textPrimary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          if (_dateRange != null)
                            IconButton(
                              icon: Icon(Icons.close,
                                  color: theme.error, size: 18),
                              onPressed: () {
                                setState(() => _dateRange = null);
                              },
                              tooltip: 'Limpiar',
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Filtro de cajero
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _selectedCashier,
                    decoration: InputDecoration(
                      labelText: 'Cajero',
                      prefixIcon:
                          Icon(Icons.person_rounded, color: theme.primary),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('Todos los cajeros'),
                      ),
                      ...availableCashiers.map((cashier) {
                        return DropdownMenuItem(
                          value: cashier,
                          child: Text(cashier),
                        );
                      }),
                    ],
                    onChanged: (cashier) {
                      setState(() => _selectedCashier = cashier);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Limpiar filtros
                if (_dateRange != null || _selectedCashier != null)
                  OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _dateRange = null;
                        _selectedCashier = null;
                      });
                    },
                    icon: const Icon(Icons.clear_all_rounded),
                    label: const Text('Limpiar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.error,
                      side: BorderSide(color: theme.error, width: 1.5),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),

        // Header con estadísticas
        Container(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          decoration: BoxDecoration(
            color: theme.surface,
            border: Border(
              bottom: BorderSide(color: theme.border),
            ),
          ),
          child: isMobile
              ? Column(
                  children: [
                    _buildStatCard(
                      icon: Icons.receipt_long_rounded,
                      label: 'Total Ventas',
                      value: filteredSales.length.toString(),
                      color: theme.primary,
                      theme: theme,
                      isMobile: true,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.attach_money_rounded,
                            label: 'Total Recaudado',
                            value: _calculateTotal(filteredSales),
                            color: theme.success,
                            theme: theme,
                            isMobile: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.trending_up_rounded,
                            label: 'Promedio/Venta',
                            value: _calculateAverage(filteredSales),
                            color: theme.accent,
                            theme: theme,
                            isMobile: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              : Row(
                  children: [
                    // Total de ventas
                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.receipt_long_rounded,
                        label: 'Total Ventas',
                        value: filteredSales.length.toString(),
                        color: theme.primary,
                        theme: theme,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Total recaudado
                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.attach_money_rounded,
                        label: 'Total Recaudado',
                        value: _calculateTotal(filteredSales),
                        color: theme.success,
                        theme: theme,
                        isMobile: false,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Promedio por venta
                    Expanded(
                      child: _buildStatCard(
                        icon: Icons.trending_up_rounded,
                        label: 'Promedio/Venta',
                        value: _calculateAverage(filteredSales),
                        color: theme.accent,
                        theme: theme,
                        isMobile: false,
                      ),
                    ),
                  ],
                ),
        ),

        // Contenido principal
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: filteredSales.isEmpty
                ? _buildEmptyState(theme)
                : isMobile
                    ? _buildMobileList(filteredSales, theme)
                    : SalesPlutoGrid(
                        sales: filteredSales,
                        onViewDetails: (sale) => _showSaleDetail(context, sale),
                      ),
          ),
        ),
      ],
    );
  }

  /// Aplicar filtros a las ventas
  List<Sale> _applyFilters(List<Sale> sales) {
    // Crear una copia mutable de la lista para evitar errores de modificación
    var filtered = List<Sale>.from(sales);

    // Filtro de búsqueda por ticket
    final query = _searchController.text.trim().toUpperCase();
    if (query.isNotEmpty) {
      filtered = filtered.where((s) {
        final shortId = s.id.substring(s.id.length - 8).toUpperCase();
        return shortId.contains(query);
      }).toList();
    }

    // Filtro de rango de fechas
    if (_dateRange != null) {
      filtered = filtered.where((s) {
        final saleDate = DateTime(s.date.year, s.date.month, s.date.day);
        final start = DateTime(_dateRange!.start.year, _dateRange!.start.month,
            _dateRange!.start.day);
        final end = DateTime(
            _dateRange!.end.year, _dateRange!.end.month, _dateRange!.end.day);
        return (saleDate.isAfter(start) || saleDate.isAtSameMomentAs(start)) &&
            (saleDate.isBefore(end) || saleDate.isAtSameMomentAs(end));
      }).toList();
    }

    // Filtro de cajero
    if (_selectedCashier != null) {
      filtered = filtered.where((s) => s.cashier == _selectedCashier).toList();
    }

    // Ordenar por fecha descendente (más recientes primero)
    filtered.sort((a, b) => b.date.compareTo(a.date));

    return filtered;
  }

  /// Card de estadística
  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required AppThemeExtension theme,
    required bool isMobile,
  }) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: isMobile ? 18 : 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: isMobile ? 11 : 12,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: isMobile ? 16 : 20,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  /// Calcular total recaudado
  String _calculateTotal(List<Sale> sales) {
    if (sales.isEmpty) return moneyFormat(0.0);
    final total = sales.fold<double>(0.0, (sum, sale) => sum + sale.total);
    return moneyFormat(total);
  }

  /// Calcular promedio por venta
  String _calculateAverage(List<Sale> sales) {
    if (sales.isEmpty) return moneyFormat(0.0);
    final total = sales.fold<double>(0.0, (sum, sale) => sum + sale.total);
    final average = total / sales.length;
    return moneyFormat(average);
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
              'No se encontraron ventas',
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

  /// Lista mobile de ventas
  Widget _buildMobileList(List<Sale> sales, AppThemeExtension theme) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: sales.length,
      itemBuilder: (context, index) {
        final sale = sales[index];
        return _buildMobileSaleCard(sale, theme);
      },
    );
  }

  /// Card de venta para mobile
  Widget _buildMobileSaleCard(Sale sale, AppThemeExtension theme) {
    final shortId = sale.id.substring(sale.id.length - 8).toUpperCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showSaleDetail(context, sale),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '#$shortId',
                      style: TextStyle(
                        color: theme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${sale.date.hour.toString().padLeft(2, '0')}:${sale.date.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      color: theme.textSecondary,
                      fontSize: 13,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Cajero y productos
              Row(
                children: [
                  Icon(Icons.person_rounded,
                      size: 16, color: theme.textSecondary),
                  const SizedBox(width: 6),
                  Text(
                    sale.cashier,
                    style: TextStyle(
                      color: theme.textPrimary,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(Icons.shopping_bag_rounded,
                      size: 16, color: theme.textSecondary),
                  const SizedBox(width: 6),
                  Text(
                    '${sale.itemCount} ${sale.itemCount == 1 ? 'producto' : 'productos'}',
                    style: TextStyle(
                      color: theme.textPrimary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Total
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: theme.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'TOTAL',
                      style: TextStyle(
                        color: theme.success,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      moneyFormat(sale.total),
                      style: TextStyle(
                        color: theme.success,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Mostrar detalle de venta
  void _showSaleDetail(BuildContext context, Sale sale) {
    showDialog(
      context: context,
      builder: (context) => SaleDetailDialog(sale: sale),
    );
  }

  /// Seleccionar rango de fechas
  Future<void> _pickDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2026, 12, 31),
      initialDateRange: _dateRange,
      builder: (context, child) {
        final theme = AppTheme.of(context);
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: theme.primary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _dateRange = picked);
    }
  }

  /// Mostrar modal de filtros (móvil)
  void _showFiltersModal(BuildContext context) {
    final theme = AppTheme.of(context);
    final salesHistoryProvider = context.read<SalesHistoryProvider>();

    // Obtener lista única de cajeros
    final availableCashiers =
        salesHistoryProvider.sales.map((s) => s.cashier).toSet().toList();
    availableCashiers.sort();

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

            // Rango de fechas
            InkWell(
              onTap: () async {
                Navigator.of(context).pop();
                await _pickDateRange(context);
              },
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: theme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.date_range_rounded,
                      color: theme.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Rango de Fechas',
                            style: TextStyle(
                              color: theme.textSecondary,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _dateRange != null
                                ? '${dateFormat(_dateRange!.start)} - ${dateFormat(_dateRange!.end)}'
                                : 'Todas las fechas',
                            style: TextStyle(
                              color: theme.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    if (_dateRange != null)
                      IconButton(
                        icon: Icon(Icons.close, color: theme.error, size: 18),
                        onPressed: () {
                          setState(() => _dateRange = null);
                          Navigator.of(context).pop();
                        },
                        tooltip: 'Limpiar',
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Filtro de cajero
            DropdownButtonFormField<String>(
              value: _selectedCashier,
              decoration: InputDecoration(
                labelText: 'Cajero',
                prefixIcon: Icon(Icons.person_rounded, color: theme.primary),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Todos los cajeros'),
                ),
                ...availableCashiers.map((cashier) {
                  return DropdownMenuItem(
                    value: cashier,
                    child: Text(cashier),
                  );
                }),
              ],
              onChanged: (value) {
                setState(() => _selectedCashier = value);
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
                      '${_applyFilters(salesHistoryProvider.sales).length} ventas encontradas',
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
                if (_dateRange != null || _selectedCashier != null)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          _dateRange = null;
                          _selectedCashier = null;
                        });
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(Icons.clear_all_rounded),
                      label: const Text('Limpiar Filtros'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.error,
                        side: BorderSide(color: theme.error, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                if (_dateRange != null || _selectedCashier != null)
                  const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Aplicar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
