import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Configuración del Sistema (Fase 9)
class ConfiguracionPage extends StatelessWidget {
  const ConfiguracionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Center(
      child: Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.settings_rounded,
              size: 80,
              color: theme.textSecondary,
            ),
            const SizedBox(height: 24),
            Text(
              'Configuración del Sistema',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Parámetros del sistema (Fase 9)',
              style: TextStyle(
                fontSize: 16,
                color: theme.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
