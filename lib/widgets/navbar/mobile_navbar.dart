import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/navigation_provider.dart';
import 'package:url_launcher/url_launcher.dart';

/// Drawer de navegación para mobile
class MobileNavbar extends StatelessWidget {
  const MobileNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final navigationProvider = context.watch<NavigationProvider>();

    return Drawer(
      backgroundColor: theme.surface,
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: BoxDecoration(
              color: theme.primary,
            ),
            child: Column(
              children: [
                Icon(
                  Icons.qr_code_scanner_rounded,
                  size: 56,
                  color: Colors.white,
                ),
                const SizedBox(height: 16),
                Text(
                  'POS Demo',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Lector de Códigos',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),

          // Menu items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 16),
              children: [
                _buildNavItem(
                  context,
                  icon: Icons.qr_code_scanner_rounded,
                  label: 'Lector de Códigos',
                  route: Routes.scanner,
                  isActive: navigationProvider.isCurrentRoute(Routes.scanner),
                  theme: theme,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.shopping_cart_rounded,
                  label: 'Venta Actual',
                  route: Routes.currentSale,
                  isActive:
                      navigationProvider.isCurrentRoute(Routes.currentSale),
                  theme: theme,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.inventory_2_rounded,
                  label: 'Inventario',
                  route: Routes.inventory,
                  isActive: navigationProvider.isCurrentRoute(Routes.inventory),
                  theme: theme,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.receipt_long_rounded,
                  label: 'Historial de Ventas',
                  route: Routes.salesHistory,
                  isActive:
                      navigationProvider.isCurrentRoute(Routes.salesHistory),
                  theme: theme,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.bar_chart_rounded,
                  label: 'Reportes',
                  route: Routes.reports,
                  isActive: navigationProvider.isCurrentRoute(Routes.reports),
                  theme: theme,
                ),
                _buildNavItem(
                  context,
                  icon: Icons.settings_rounded,
                  label: 'Configuración',
                  route: Routes.configuracion,
                  isActive:
                      navigationProvider.isCurrentRoute(Routes.configuracion),
                  theme: theme,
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
                    await launchUrl(uri, mode: LaunchMode.platformDefault);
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

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required bool isActive,
    required AppThemeExtension theme,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isActive ? theme.primary : theme.textSecondary,
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isActive ? theme.primary : theme.textPrimary,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isActive,
      selectedTileColor: theme.primary.withOpacity(0.1),
      onTap: () {
        final navigationProvider = context.read<NavigationProvider>();
        navigationProvider.setCurrentRoute(route);
        context.go(route);
        Navigator.of(context).pop(); // Cerrar drawer
      },
    );
  }
}
