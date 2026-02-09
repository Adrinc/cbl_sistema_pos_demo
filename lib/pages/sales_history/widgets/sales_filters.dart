import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/functions/date_format.dart';

/// Widget de filtros para el historial de ventas
/// Filtros: Rango de fechas + Cajero + Búsqueda por ticket
class SalesFilters extends StatelessWidget {
  final TextEditingController searchController;
  final DateTimeRange? dateRange;
  final String? selectedCashier;
  final List<String> availableCashiers;
  final VoidCallback onClearFilters;
  final Function(DateTimeRange?) onDateRangeChanged;
  final Function(String?) onCashierChanged;
  final VoidCallback onPickDateRange;

  const SalesFilters({
    super.key,
    required this.searchController,
    required this.dateRange,
    required this.selectedCashier,
    required this.availableCashiers,
    required this.onClearFilters,
    required this.onDateRangeChanged,
    required this.onCashierChanged,
    required this.onPickDateRange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final hasActiveFilters = dateRange != null ||
        selectedCashier != null ||
        searchController.text.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(
          bottom: BorderSide(color: theme.border),
        ),
      ),
      child: Column(
        children: [
          // Primera fila: Búsqueda + Botón limpiar
          Row(
            children: [
              // Campo de búsqueda por ticket
              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Buscar por # de ticket...',
                    prefixIcon: Icon(Icons.search, color: theme.primary),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear, color: theme.textSecondary),
                            onPressed: () {
                              searchController.clear();
                              // Notificar cambio
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Botón limpiar filtros
              if (hasActiveFilters)
                OutlinedButton.icon(
                  onPressed: onClearFilters,
                  icon: const Icon(Icons.clear_all_rounded),
                  label: const Text('Limpiar'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.error,
                    side: BorderSide(color: theme.error, width: 1.5),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // Segunda fila: Filtros de fecha y cajero
          Row(
            children: [
              // Rango de fechas
              Expanded(
                child: InkWell(
                  onTap: onPickDateRange,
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
                                dateRange != null
                                    ? '${dateFormat(dateRange!.start)} - ${dateFormat(dateRange!.end)}'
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
                        if (dateRange != null)
                          IconButton(
                            icon: Icon(Icons.close, color: theme.error, size: 18),
                            onPressed: () => onDateRangeChanged(null),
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
                  value: selectedCashier,
                  decoration: InputDecoration(
                    labelText: 'Cajero',
                    prefixIcon: Icon(Icons.person_rounded, color: theme.primary),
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
                  onChanged: onCashierChanged,
                ),
              ),
            ],
          ),

          // Indicador de filtros activos
          if (hasActiveFilters) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.primary.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.filter_list_rounded,
                    size: 18,
                    color: theme.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _buildActiveFiltersText(),
                      style: TextStyle(
                        color: theme.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  /// Construir texto de filtros activos
  String _buildActiveFiltersText() {
    final filters = <String>[];

    if (dateRange != null) {
      filters.add('Fecha');
    }
    if (selectedCashier != null) {
      filters.add('Cajero: $selectedCashier');
    }
    if (searchController.text.isNotEmpty) {
      filters.add('Búsqueda');
    }

    if (filters.isEmpty) return '';
    
    return 'Filtros activos: ${filters.join(', ')}';
  }
}
