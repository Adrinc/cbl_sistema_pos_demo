import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/providers/navigation_provider.dart';
import 'package:lector_codigos_barra_demo/widgets/sidebar/sidebar.dart';
import 'package:lector_codigos_barra_demo/widgets/navbar/mobile_navbar.dart';
import 'package:lector_codigos_barra_demo/widgets/header/page_header.dart';

/// Contenedor principal con Sidebar (desktop) o Navbar (mobile)
class MainContainerPage extends StatefulWidget {
  final Widget child;

  const MainContainerPage({
    super.key,
    required this.child,
  });

  @override
  State<MainContainerPage> createState() => _MainContainerPageState();
}

class _MainContainerPageState extends State<MainContainerPage> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Sincronizar NavigationProvider con la ruta actual de GoRouter
    final currentLocation = GoRouterState.of(context).uri.toString();
    final navigationProvider = context.read<NavigationProvider>();
    if (navigationProvider.currentRoute != currentLocation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        navigationProvider.setCurrentRoute(currentLocation);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final isMobile = MediaQuery.of(context).size.width <= mobileSize;

    return Scaffold(
      backgroundColor: theme.background,
      // Drawer para mobile
      drawer: isMobile ? const MobileNavbar() : null,
      body: Row(
        children: [
          // Sidebar para desktop
          if (!isMobile) const Sidebar(),

          // Contenido principal
          Expanded(
            child: Column(
              children: [
                // Header
                PageHeader(showMenuButton: isMobile),

                // Contenido de la página (SIN ScrollView - las páginas lo manejan)
                Expanded(
                  child: widget.child,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
