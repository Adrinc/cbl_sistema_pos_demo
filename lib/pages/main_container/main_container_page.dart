import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';
import 'package:lector_codigos_barra_demo/theme/theme.dart';
import 'package:lector_codigos_barra_demo/widgets/sidebar/sidebar.dart';
import 'package:lector_codigos_barra_demo/widgets/navbar/mobile_navbar.dart';
import 'package:lector_codigos_barra_demo/widgets/header/page_header.dart';

/// Contenedor principal con Sidebar (desktop) o Navbar (mobile)
class MainContainerPage extends StatelessWidget {
  final Widget child;

  const MainContainerPage({
    super.key,
    required this.child,
  });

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

                // Contenido de la página
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(isMobile ? 16 : 24),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
