import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Badge de estado para productos (stock, ventas, etc)
class StatusBadge extends StatelessWidget {
  final String label;
  final Color? color;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.label,
    this.color,
    this.icon,
  });

  /// Badge de éxito
  factory StatusBadge.success({required String label, IconData? icon}) {
    return StatusBadge(
      label: label,
      color: const Color(0xFF10B981),
      icon: icon ?? Icons.check_circle_rounded,
    );
  }

  /// Badge de advertencia
  factory StatusBadge.warning({required String label, IconData? icon}) {
    return StatusBadge(
      label: label,
      color: const Color(0xFFF59E0B),
      icon: icon ?? Icons.warning_rounded,
    );
  }

  /// Badge de error
  factory StatusBadge.error({required String label, IconData? icon}) {
    return StatusBadge(
      label: label,
      color: const Color(0xFFEF4444),
      icon: icon ?? Icons.error_rounded,
    );
  }

  /// Badge informativo
  factory StatusBadge.info({required String label, IconData? icon}) {
    return StatusBadge(
      label: label,
      color: const Color(0xFF3B82F6),
      icon: icon ?? Icons.info_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final effectiveColor = color ?? theme.textSecondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: effectiveColor.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: effectiveColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 16,
              color: effectiveColor,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              color: effectiveColor,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
