/// Constantes globales para Demo POS con Lector de Códigos
/// Configuración y valores constantes del sistema

// ========================================================================
// INFORMACIÓN DE LA EMPRESA
// ========================================================================

const String companyName = 'CBLuna Demo Store';
const String companyFullName = 'CBLuna - Sistema POS Demo';
const String companyTagline = 'Punto de Venta con Lector de Códigos';

// ========================================================================
// CONFIGURACIÓN DEL SISTEMA
// ========================================================================

/// Key para persistencia del modo tema
const String kThemeModeKey = '__theme_mode__';

/// Breakpoint responsivo (mobile < 768px, desktop >= 768px)
const int mobileSize = 768;

// ========================================================================
// INFORMACIÓN DE LA DEMO
// ========================================================================

const String demoVersion = '1.0.0';
const String demoTag = '🎮 Demo Interactiva';
const String demoDisclaimer = 'Datos simulados - Sin persistencia';

// ========================================================================
// RUTAS DE NAVEGACIÓN
// ========================================================================

class Routes {
  // Página principal (Landing)
  static const String scanner = '/';

  // Venta actual
  static const String currentSale = '/venta-actual';

  // Inventario
  static const String inventory = '/inventario';

  // Historial de ventas
  static const String salesHistory = '/historial';

  // Reportes
  static const String reports = '/reportes';

  // Configuración
  static const String configuracion = '/configuracion';

  // 404
  static const String notFound = '/404';

  // Salir (redirect externo)
  static const String exit = 'https://cbluna.com/';
}

// ========================================================================
// CONFIGURACIÓN POS
// ========================================================================

/// Tasa de IVA (16% en México)
const double taxRate = 0.16;

/// Moneda utilizada
const String currency = 'USD';

/// Símbolo de moneda
const String currencySymbol = '\$';

/// Formato completo de moneda (ejemplo: "$ 15,000.00 USD")
/// Esta función está deprecada, usa moneyFormat de functions/money_format.dart
@Deprecated('Usa moneyFormat en su lugar')
String formatCurrency(double amount) =>
    '$currencySymbol ${amount.toStringAsFixed(2)} $currency';

/// Umbral de stock bajo (alerta en amarillo/rojo)
const int lowStockThreshold = 10;

/// Umbral de stock crítico (alerta en rojo)
const int criticalStockThreshold = 0;

// ========================================================================
// CATEGORÍAS DE PRODUCTOS
// ========================================================================

class ProductCategories {
  static const String bebidas = 'Bebidas';
  static const String snacks = 'Snacks';
  static const String panaderia = 'Panadería';
  static const String lacteos = 'Lácteos';
  static const String limpieza = 'Limpieza';
  static const String electronica = 'Electrónica';
  static const String farmacia = 'Farmacia';
  static const String cuidadoPersonal = 'Cuidado Personal';

  static const List<String> all = [
    bebidas,
    snacks,
    panaderia,
    lacteos,
    limpieza,
    electronica,
    farmacia,
    cuidadoPersonal,
  ];
}

// ========================================================================
// UNIDADES DE MEDIDA
// ========================================================================

class ProductUnits {
  static const String pieza = 'pza';
  static const String kilogramo = 'kg';
  static const String litro = 'lt';
  static const String paquete = 'paq';
  static const String caja = 'caja';
  static const String unidad = 'u';

  static const List<String> all = [
    pieza,
    kilogramo,
    litro,
    paquete,
    caja,
    unidad,
  ];
}

// ========================================================================
// CONFIGURACIÓN DE SCANNING
// ========================================================================

/// Duración de la animación de escaneo (milisegundos)
const int scanAnimationDuration = 2500;

/// Tipos de códigos soportados
class CodeTypes {
  static const String barcode = 'barcode';
  static const String qr = 'qr';
}

/// Número de productos a mostrar en "Últimos escaneados"
const int lastScannedCount = 3;

// ========================================================================
// CONFIGURACIÓN DE PLUTO GRID
// ========================================================================

/// Filas por página en tablas
const int gridPageSize = 15;

/// Alto de fila en PlutoGrid
const double gridRowHeight = 50.0;

// ========================================================================
// CONFIGURACIÓN DE REPORTES
// ========================================================================

/// Días de historial para reportes por defecto
const int defaultReportDays = 30;

/// Colores para gráficos (FL Chart)
class ChartColors {
  static const primary = 0xFF1E3A8A;
  static const secondary = 0xFF10B981;
  static const accent = 0xFF3B82F6;
  static const warning = 0xFFF59E0B;
  static const error = 0xFFEF4444;
  static const success = 0xFF10B981;
}

// ========================================================================
// CLASES DE CONFIGURACIÓN AGREGADAS (para compatibilidad con código existente)
// ========================================================================

/// Configuración del sistema POS
class PosConfig {
  static const double taxRate = 0.16;
  static const String currency = 'USD';
  static const int lowStockThreshold = 10;
  static const int mobileSize = 768;
}

/// Configuración de escaneo
class ScanningConfig {
  static const int scanAnimationDuration = 2500;
  static const int lastScannedCount = 3;
}

/// Configuración de PlutoGrid
class PlutoGridConfig {
  static const int gridPageSize = 15;
  static const double gridRowHeight = 50.0;
}
