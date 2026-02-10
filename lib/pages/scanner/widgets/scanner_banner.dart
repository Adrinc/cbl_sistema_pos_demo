import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Banner informativo sobre integración con pistola scanner (dismissible)
class ScannerBanner extends StatefulWidget {
  const ScannerBanner({super.key});

  @override
  State<ScannerBanner> createState() => _ScannerBannerState();
}

class _ScannerBannerState extends State<ScannerBanner> {
  bool _isDismissed = false;

  @override
  Widget build(BuildContext context) {
    if (_isDismissed) return const SizedBox.shrink();

    final theme = AppTheme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.secondary.withValues(alpha: 0.15),
            theme.secondary.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.secondary.withValues(alpha: 0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.secondary.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Row(
            children: [
              // Icono Left
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.secondary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.info_rounded,
                  color: theme.secondary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),

              // Texto
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sistema integrado con pistola scanner',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'En esta demo se simula el comportamiento de un scanner de mano. En producción, se integraría directamente con tu pistola de códigos.',
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              // Botón cerrar
              const SizedBox(width: 12),
              IconButton(
                onPressed: () {
                  setState(() => _isDismissed = true);
                },
                icon: Icon(
                  Icons.close_rounded,
                  color: theme.textSecondary,
                  size: 20,
                ),
                tooltip: 'Cerrar',
                style: IconButton.styleFrom(
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
