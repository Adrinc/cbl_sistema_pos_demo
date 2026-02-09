import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/theme_provider.dart';
import 'package:lector_codigos_barra_demo/widgets/chatbot/ai_assistant_dialog.dart';

/// Header superior con botones de tema y chatbot
class PageHeader extends StatelessWidget {
  final bool showMenuButton;

  const PageHeader({
    super.key,
    this.showMenuButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final themeProvider = context.watch<ThemeProvider>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: theme.surface,
        border: Border(
          bottom: BorderSide(color: theme.border, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: theme.textPrimary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Menú hamburguesa (mobile)
          if (showMenuButton) ...[
            IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
              icon: const Icon(Icons.menu_rounded),
              tooltip: 'Menú',
            ),
            const SizedBox(width: 8),
          ],

          // Título
          Expanded(
            child: Text(
              _getPageTitle(context),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: theme.textPrimary,
              ),
            ),
          ),

          // Botón de AI Assistant
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => const AiAssistantDialog(),
              );
            },
            icon: const Icon(Icons.smart_toy_outlined),
            tooltip: 'Asistente IA',
            color: theme.accent,
          ),

          const SizedBox(width: 8),

          // Botón de tema
          IconButton(
            onPressed: () {
              themeProvider.toggleTheme();
            },
            icon: Icon(
              themeProvider.isDarkMode
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
            tooltip: themeProvider.isDarkMode
                ? 'Modo claro'
                : 'Modo oscuro',
          ),
        ],
      ),
    );
  }

  String _getPageTitle(BuildContext context) {
    final route = ModalRoute.of(context)?.settings.name;
    
    switch (route) {
      case '/':
        return 'Lector de Códigos';
      case '/venta-actual':
        return 'Venta Actual';
      case '/inventario':
        return 'Gestión de Inventario';
      case '/historial':
        return 'Historial de Ventas';
      case '/reportes':
        return 'Reportes y Estadísticas';
      case '/configuracion':
        return 'Configuración del Sistema';
      default:
        return 'Sistema POS';
    }
  }
}
