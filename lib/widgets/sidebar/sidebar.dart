import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/navigation_provider.dart';
import 'package:lector_codigos_barra_demo/widgets/sidebar/sidebar_item.dart';
import 'package:url_launcher/url_launcher.dart';

/// Sidebar para navegación en desktop
class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final navigationProvider = context.watch<NavigationProvider>();

    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(
          right: BorderSide(color: theme.border, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo / Header
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.qr_code_scanner_rounded,
                  size: 48,
                  color: theme.primary,
                ),
                const SizedBox(height: 12),
                Text(
                  'POS Demo',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: theme.textPrimary,
                  ),
                ),
                Text(
                  'Lector de Códigos',
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          Divider(color: theme.border, height: 1),

          // Menu items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              children: [
                SidebarItem(
                  icon: Icons.qr_code_scanner_rounded,
                  label: 'Lector de Códigos',
                  route: Routes.scanner,
                  isActive: navigationProvider.isCurrentRoute(Routes.scanner),
                ),
                const SizedBox(height: 8),
                SidebarItem(
                  icon: Icons.shopping_cart_rounded,
                  label: 'Venta Actual',
                  route: Routes.currentSale,
                  isActive:
                      navigationProvider.isCurrentRoute(Routes.currentSale),
                ),
                const SizedBox(height: 8),
                SidebarItem(
                  icon: Icons.inventory_2_rounded,
                  label: 'Inventario',
                  route: Routes.inventory,
                  isActive: navigationProvider.isCurrentRoute(Routes.inventory),
                ),
                const SizedBox(height: 8),
                SidebarItem(
                  icon: Icons.receipt_long_rounded,
                  label: 'Historial de Ventas',
                  route: Routes.salesHistory,
                  isActive:
                      navigationProvider.isCurrentRoute(Routes.salesHistory),
                ),
                const SizedBox(height: 8),
                SidebarItem(
                  icon: Icons.bar_chart_rounded,
                  label: 'Reportes',
                  route: Routes.reports,
                  isActive: navigationProvider.isCurrentRoute(Routes.reports),
                ),
                const SizedBox(height: 8),
                SidebarItem(
                  icon: Icons.settings_rounded,
                  label: 'Configuración',
                  route: Routes.configuracion,
                  isActive:
                      navigationProvider.isCurrentRoute(Routes.configuracion),
                ),
              ],
            ),
          ),

          Divider(color: theme.border, height: 1),

          // Exit button
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () async {
                  final uri = Uri.parse('https://cbluna.com/');
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(
                      uri,
                      webOnlyWindowName: '_self',
                    );
                  }
                },
                icon: const Icon(Icons.exit_to_app_rounded),
                label: const Text('Salir de la Demo'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
