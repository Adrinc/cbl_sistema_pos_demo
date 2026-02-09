import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Variables globales y configuración compartida
/// Keys globales para navegación y snackbars

// ========================================================================
// GLOBAL KEYS
// ========================================================================

/// Key global para mostrar SnackBars desde cualquier parte de la app
final GlobalKey<ScaffoldMessengerState> snackbarKey =
    GlobalKey<ScaffoldMessengerState>();

/// Key global para navegación
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// ========================================================================
// SHARED PREFERENCES
// ========================================================================

/// Instancia de SharedPreferences (debe inicializarse en main)
late final SharedPreferences prefs;

/// Inicializar SharedPreferences antes de runApp()
Future<void> initGlobals() async {
  prefs = await SharedPreferences.getInstance();
}

// ========================================================================
// HELPER FUNCTIONS
// ========================================================================

/// Mostrar SnackBar desde cualquier lugar
void showSnackBar(String message, {bool isError = false}) {
  snackbarKey.currentState?.showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: isError ? Colors.red : Colors.green,
      duration: const Duration(seconds: 3),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    ),
  );
}

/// Mostrar SnackBar de éxito
void showSuccessSnack(String message) {
  showSnackBar(message, isError: false);
}

/// Mostrar SnackBar de error
void showErrorSnack(String message) {
  showSnackBar(message, isError: true);
}

/// Obtener contexto desde el GlobalKey (usar con precaución)
BuildContext? get globalContext => navigatorKey.currentContext;
