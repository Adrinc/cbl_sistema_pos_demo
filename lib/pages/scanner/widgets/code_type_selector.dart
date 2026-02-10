import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';

/// Selector de tipo de código (Barcode / QR / Manual)
class CodeTypeSelector extends StatelessWidget {
  final String selectedType; // 'barcode' | 'qr' | 'manual'
  final Function(String) onChanged;

  const CodeTypeSelector({
    super.key,
    required this.selectedType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= 768;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildOption(
            context: context,
            theme: theme,
            icon: Icons.barcode_reader,
            label: 'Barcode',
            value: 'barcode',
            isSelected: selectedType == 'barcode',
            isMobile: isMobile,
          ),
          const SizedBox(width: 4),
          _buildOption(
            context: context,
            theme: theme,
            icon: Icons.qr_code_2_rounded,
            label: 'QR',
            value: 'qr',
            isSelected: selectedType == 'qr',
            isMobile: isMobile,
          ),
          const SizedBox(width: 4),
          _buildOption(
            context: context,
            theme: theme,
            icon: Icons.keyboard_rounded,
            label: 'Manual',
            value: 'manual',
            isSelected: selectedType == 'manual',
            isMobile: isMobile,
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required AppThemeExtension theme,
    required IconData icon,
    required String label,
    required String value,
    required bool isSelected,
    required bool isMobile,
  }) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onChanged(value),
          borderRadius: BorderRadius.circular(8),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 20,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? theme.primary.withValues(alpha: 0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? theme.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: isSelected ? theme.primary : theme.textSecondary,
                  size: isMobile ? 20 : 22,
                ),
                if (!isMobile) ...[
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isSelected ? theme.primary : theme.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
