import 'package:flutter/material.dart';

/// Sistema de temas para Demo POS con Lector de Códigos
/// Tema corporativo profesional con modo claro/oscuro
class AppTheme {
  // ========================================================================
  // LIGHT MODE COLORS
  // ========================================================================
  
  static const Color _lightPrimary = Color(0xFF1E3A8A); // Deep corporate blue
  static const Color _lightPrimaryHover = Color(0xFF2749A6);
  static const Color _lightSecondary = Color(0xFF10B981); // Emerald green
  static const Color _lightSecondaryHover = Color(0xFF059669);
  static const Color _lightAccent = Color(0xFF3B82F6); // Bright blue
  static const Color _lightSuccess = Color(0xFF10B981); // Green
  static const Color _lightWarning = Color(0xFFF59E0B); // Amber
  static const Color _lightError = Color(0xFFEF4444); // Red
  static const Color _lightBackground = Color(0xFFF8FAFC); // Light gray
  static const Color _lightSurface = Color(0xFFFFFFFF); // White
  static const Color _lightBorder = Color(0xFFE5E7EB); // Light border
  static const Color _lightTextPrimary = Color(0xFF0F172A); // Dark blue-gray
  static const Color _lightTextSecondary = Color(0xFF475569); // Medium gray
  static const Color _lightTextDisabled = Color(0xFF94A3B8); // Light gray

  // ========================================================================
  // DARK MODE COLORS
  // ========================================================================
  
  static const Color _darkPrimary = Color(0xFF3B82F6); // Bright blue
  static const Color _darkPrimaryHover = Color(0xFF60A5FA);
  static const Color _darkSecondary = Color(0xFF34D399); // Light emerald
  static const Color _darkSecondaryHover = Color(0xFF10B981);
  static const Color _darkAccent = Color(0xFF60A5FA); // Light blue
  static const Color _darkSuccess = Color(0xFF34D399);
  static const Color _darkWarning = Color(0xFFFBBF24);
  static const Color _darkError = Color(0xFFF87171);
  static const Color _darkBackground = Color(0xFF0F172A); // Deep dark blue
  static const Color _darkSurface = Color(0xFF1E293B); // Slate
  static const Color _darkBorder = Color(0xFF334155); // Dark border
  static const Color _darkTextPrimary = Color(0xFFF1F5F9); // Off-white
  static const Color _darkTextSecondary = Color(0xFF94A3B8); // Light gray
  static const Color _darkTextDisabled = Color(0xFF64748B); // Muted gray

  // ========================================================================
  // EXTENSION METHODS
  // ========================================================================

  /// Extensión para acceder a colores personalizados desde el contexto
  static AppThemeExtension of(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.light
        ? lightThemeExtension
        : darkThemeExtension;
  }

  // ========================================================================
  // LIGHT THEME
  // ========================================================================

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // Color scheme
      colorScheme: const ColorScheme.light(
        primary: _lightPrimary,
        secondary: _lightSecondary,
        surface: _lightSurface,
        error: _lightError,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: _lightTextPrimary,
        onError: Colors.white,
      ),

      // Background
      scaffoldBackgroundColor: _lightBackground,

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: _lightSurface,
        foregroundColor: _lightTextPrimary,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: _lightTextPrimary),
      ),

      // Card
      cardTheme: CardThemeData(
        color: _lightSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: _lightBorder, width: 1),
        ),
        shadowColor: _lightTextPrimary.withOpacity(0.05),
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _lightPrimary,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _lightPrimary,
          side: const BorderSide(color: _lightPrimary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _lightPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _lightError, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: _lightBorder,
        thickness: 1,
        space: 1,
      ),

      // Extensions
      extensions: [lightThemeExtension],
    );
  }

  // ========================================================================
  // DARK THEME
  // ========================================================================

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // Color scheme
      colorScheme: const ColorScheme.dark(
        primary: _darkPrimary,
        secondary: _darkSecondary,
        surface: _darkSurface,
        error: _darkError,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: _darkTextPrimary,
        onError: Colors.white,
      ),

      // Background
      scaffoldBackgroundColor: _darkBackground,

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: _darkSurface,
        foregroundColor: _darkTextPrimary,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: _darkTextPrimary),
      ),

      // Card
      cardTheme: CardThemeData(
        color: _darkSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: _darkBorder, width: 1),
        ),
        shadowColor: Colors.black.withOpacity(0.3),
      ),

      // Elevated Button
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _darkPrimary,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Outlined Button
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _darkPrimary,
          side: const BorderSide(color: _darkPrimary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      // Text Button
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _darkPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),

      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: _darkError, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: _darkBorder,
        thickness: 1,
        space: 1,
      ),

      // Extensions
      extensions: [darkThemeExtension],
    );
  }

  // ========================================================================
  // THEME EXTENSIONS (Colores personalizados)
  // ========================================================================

  static const AppThemeExtension lightThemeExtension = AppThemeExtension(
    primary: _lightPrimary,
    primaryHover: _lightPrimaryHover,
    secondary: _lightSecondary,
    secondaryHover: _lightSecondaryHover,
    accent: _lightAccent,
    success: _lightSuccess,
    warning: _lightWarning,
    error: _lightError,
    background: _lightBackground,
    surface: _lightSurface,
    border: _lightBorder,
    textPrimary: _lightTextPrimary,
    textSecondary: _lightTextSecondary,
    textDisabled: _lightTextDisabled,
  );

  static const AppThemeExtension darkThemeExtension = AppThemeExtension(
    primary: _darkPrimary,
    primaryHover: _darkPrimaryHover,
    secondary: _darkSecondary,
    secondaryHover: _darkSecondaryHover,
    accent: _darkAccent,
    success: _darkSuccess,
    warning: _darkWarning,
    error: _darkError,
    background: _darkBackground,
    surface: _darkSurface,
    border: _darkBorder,
    textPrimary: _darkTextPrimary,
    textSecondary: _darkTextSecondary,
    textDisabled: _darkTextDisabled,
  );
}

// ========================================================================
// THEME EXTENSION CLASS
// ========================================================================

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final Color primary;
  final Color primaryHover;
  final Color secondary;
  final Color secondaryHover;
  final Color accent;
  final Color success;
  final Color warning;
  final Color error;
  final Color background;
  final Color surface;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textDisabled;

  const AppThemeExtension({
    required this.primary,
    required this.primaryHover,
    required this.secondary,
    required this.secondaryHover,
    required this.accent,
    required this.success,
    required this.warning,
    required this.error,
    required this.background,
    required this.surface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
  });

  @override
  ThemeExtension<AppThemeExtension> copyWith({
    Color? primary,
    Color? primaryHover,
    Color? secondary,
    Color? secondaryHover,
    Color? accent,
    Color? success,
    Color? warning,
    Color? error,
    Color? background,
    Color? surface,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
  }) {
    return AppThemeExtension(
      primary: primary ?? this.primary,
      primaryHover: primaryHover ?? this.primaryHover,
      secondary: secondary ?? this.secondary,
      secondaryHover: secondaryHover ?? this.secondaryHover,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
    );
  }

  @override
  ThemeExtension<AppThemeExtension> lerp(
    ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) return this;
    return AppThemeExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryHover: Color.lerp(primaryHover, other.primaryHover, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryHover: Color.lerp(secondaryHover, other.secondaryHover, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
    );
  }
}
