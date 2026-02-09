import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/navigation_provider.dart';

/// Item individual del sidebar
class SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final String route;
  final bool isActive;

  const SidebarItem({
    super.key,
    required this.icon,
    required this.label,
    required this.route,
    this.isActive = false,
  });

  @override
  State<SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final navigationProvider = context.read<NavigationProvider>();

    final isActive = widget.isActive;
    final backgroundColor = isActive
        ? theme.primary.withOpacity(0.1)
        : _isHovered
            ? theme.primary.withOpacity(0.05)
            : Colors.transparent;

    final textColor = isActive ? theme.primary : theme.textPrimary;
    final iconColor = isActive ? theme.primary : theme.textSecondary;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: InkWell(
        onTap: () {
          context.go(widget.route);
          navigationProvider.setCurrentRoute(widget.route);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: isActive
                ? Border.all(color: theme.primary, width: 1)
                : null,
          ),
          child: Row(
            children: [
              Icon(
                widget.icon,
                size: 22,
                color: iconColor,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
