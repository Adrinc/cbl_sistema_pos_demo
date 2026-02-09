import 'package:flutter/foundation.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Provider para gestión de navegación entre páginas
class NavigationProvider extends ChangeNotifier {
  String _currentRoute = Routes.scanner; // Landing page por defecto

  String get currentRoute => _currentRoute;

  /// Cambiar la ruta actual
  void setCurrentRoute(String route) {
    if (_currentRoute != route) {
      _currentRoute = route;
      notifyListeners();
    }
  }

  /// Verificar si una ruta es la actual
  bool isCurrentRoute(String route) {
    return _currentRoute == route;
  }

  /// Resetear a página inicial
  void goToHome() {
    setCurrentRoute(Routes.scanner);
  }
}
