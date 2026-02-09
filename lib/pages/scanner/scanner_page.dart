import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Lector de Códigos (Landing Page)
/// PLACEHOLDER - Será implementado en Fase 4
class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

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
              Icons.qr_code_scanner_rounded,
              size: 80,
              color: theme.primary,
            ),
            const SizedBox(height: 24),
            Text(
              'Lector de Códigos',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Página principal de escaneo (Fase 4)',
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
