import 'package:flutter/material.dart';
import 'package:lector_codigos_barra_demo/helpers/globals.dart';

/// Provider para gestión del tema (light/dark)
class ThemeProvider extends ChangeNotifier {
  static const String _themeModeKey = '__theme_mode__';
  
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Inicializar tema desde SharedPreferences
  Future<void> initTheme() async {
    final savedThemeMode = prefs.getString(_themeModeKey);
    
    if (savedThemeMode != null) {
      if (savedThemeMode == 'dark') {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
      notifyListeners();
    }
  }

  /// Alternar entre light y dark mode
  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    
    // Guardar preferencia
    await prefs.setString(
      _themeModeKey,
      _themeMode == ThemeMode.dark ? 'dark' : 'light',
    );
    
    notifyListeners();
  }

  /// Establecer tema específico
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      
      // Guardar preferencia
      await prefs.setString(
        _themeModeKey,
        mode == ThemeMode.dark ? 'dark' : 'light',
      );
      
      notifyListeners();
    }
  }
}
