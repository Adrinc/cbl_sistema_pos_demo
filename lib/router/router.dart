import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/helpers/globals.dart';
import 'package:lector_codigos_barra_demo/pages/main_container/main_container_page.dart';
import 'package:lector_codigos_barra_demo/pages/scanner/scanner_page.dart';
import 'package:lector_codigos_barra_demo/pages/current_sale/current_sale_page.dart';
import 'package:lector_codigos_barra_demo/pages/inventory/inventory_page.dart';
import 'package:lector_codigos_barra_demo/pages/sales_history/sales_history_page.dart';
import 'package:lector_codigos_barra_demo/pages/reports/reports_page.dart';
import 'package:lector_codigos_barra_demo/pages/configuracion/configuracion_page.dart';
import 'package:lector_codigos_barra_demo/pages/page_not_found/page_not_found.dart';

/// Configuración de rutas del sistema POS
final GoRouter router = GoRouter(
  debugLogDiagnostics: false,
  navigatorKey: navigatorKey,
  initialLocation: Routes.scanner, // Landing page
  errorBuilder: (context, state) => const PageNotFound(),
  routes: <RouteBase>[
    ShellRoute(
      builder: (context, state, child) {
        return MainContainerPage(child: child);
      },
      routes: [
        // Lector de Códigos (Landing)
        GoRoute(
          path: Routes.scanner,
          name: 'scanner',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ScannerPage(),
          ),
        ),

        // Venta Actual
        GoRoute(
          path: Routes.currentSale,
          name: 'current_sale',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const CurrentSalePage(),
          ),
        ),

        // Inventario
        GoRoute(
          path: Routes.inventory,
          name: 'inventory',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const InventoryPage(),
          ),
        ),

        // Historial de Ventas
        GoRoute(
          path: Routes.salesHistory,
          name: 'sales_history',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const SalesHistoryPage(),
          ),
        ),

        // Reportes
        GoRoute(
          path: Routes.reports,
          name: 'reports',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ReportsPage(),
          ),
        ),

        // Configuración
        GoRoute(
          path: Routes.configuracion,
          name: 'configuracion',
          pageBuilder: (context, state) => NoTransitionPage(
            key: state.pageKey,
            child: const ConfiguracionPage(),
          ),
        ),
      ],
    ),
  ],
);
