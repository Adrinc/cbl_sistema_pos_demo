import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Dialog simulado de asistente IA
class AiAssistantDialog extends StatelessWidget {
  const AiAssistantDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500),
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icono animado
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.accent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.smart_toy_rounded,
                size: 64,
                color: theme.accent,
              ),
            ),

            const SizedBox(height: 24),

            // Título
            Text(
              'Asistente IA',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: theme.textPrimary,
              ),
            ),

            const SizedBox(height: 16),

            // Mensaje
            Text(
              'Este sistema puede integrar un asistente de IA para responder preguntas sobre productos, precios, stock, historial de ventas y recomendaciones en tiempo real.',
              style: TextStyle(
                fontSize: 16,
                color: theme.textSecondary,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // Características
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.success.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFeature(
                    icon: Icons.search_rounded,
                    text: 'Búsqueda inteligente de productos',
                    theme: theme,
                  ),
                  const SizedBox(height: 12),
                  _buildFeature(
                    icon: Icons.inventory_rounded,
                    text: 'Consultas sobre stock y disponibilidad',
                    theme: theme,
                  ),
                  const SizedBox(height: 12),
                  _buildFeature(
                    icon: Icons.analytics_rounded,
                    text: 'Análisis de historial y tendencias',
                    theme: theme,
                  ),
                  const SizedBox(height: 12),
                  _buildFeature(
                    icon: Icons.lightbulb_rounded,
                    text: 'Recomendaciones personalizadas',
                    theme: theme,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Botón cerrar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Entendido'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature({
    required IconData icon,
    required String text,
    required AppThemeExtension theme,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: theme.success,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              color: theme.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
