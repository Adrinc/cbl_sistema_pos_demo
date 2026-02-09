# Copilot Instructions for Barcode & QR Scanner POS Demo

## ⚠️ REGLA CRÍTICA - SIEMPRE EJECUTAR EN WEB
**Esta es una aplicación WEB. Siempre usar Chrome: `flutter run -d chrome`**
**NO usar: `flutter run -d windows`, `flutter run -d macos`, `flutter run -d linux`**
**La funcionalidad de escaneo (simulada y real) está optimizada para navegadores web (desktop y mobile)**

## Project Overview
**Demo de Sistema POS con Lector de Códigos de Barra y QR** is a professional Flutter web application showcasing an enterprise-grade Point of Sale (POS) system with barcode/QR scanning capabilities. Built with Provider state management, responsive design, PlutoGrid tables (desktop), FL Chart visualizations, and elegant UI components. **This is a pure demo application with hardcoded data - NO backend connections, NO authentication, NO data persistence.**

**Purpose**: Demonstrate CBLuna's capabilities in creating sophisticated retail/commercial POS systems with product scanning, inventory management, sales tracking, and real-time analytics for enterprise clients.

**Demo Context**: A modern retail store/supermarket seeking to streamline checkout operations, track inventory, and analyze sales patterns with integrated barcode/QR scanning technology.**Target Users**: Retail managers, store owners, IT directors, cashiers, inventory managers

## Architecture Patterns

### Page Structure & Modularity
- **Page Organization**: Each page has its own folder under `lib/pages/`
- **Page-Specific Widgets**: Each page folder contains its own `widgets/` subfolder for modular components
  - Example: `lib/pages/scanner/widgets/camera_simulator.dart`, `lib/pages/inventory/widgets/product_grid.dart`
  - This keeps pages under 700 lines by extracting complex components
- **Global Widgets**: Shared components (Sidebar, Header, Navbar) live in `lib/widgets/`
- **Folder Structure**:
  - `lib/pages/scanner/` → `scanner_page.dart` + `widgets/` subfolder (landing/main page)
  - `lib/pages/current_sale/` → `current_sale_page.dart` + `widgets/` subfolder
  - `lib/pages/inventory/` → `inventory_page.dart` + `widgets/` subfolder
  - `lib/widgets/` → Sidebar, Header, Navbar (used across all pages)
- **Navigation**: No transition animations when switching pages via sidebar (use `NoTransitionPage` or `pageBuilder` with zero duration)

### State Management
- **Provider Pattern**: Uses `provider: ^6.1.1` for dependency injection and state management
- **Key Providers** (in `lib/providers/`):
  - `NavigationProvider()`: Handles navigation between pages
  - `ThemeProvider()`: Manages light/dark mode toggle
  - `ScannerProvider()`: Manages scanning operations, last scanned products, scanner state
  - `CartProvider()`: Manages current sale (items in cart, quantities, totals)
  - `InventoryProvider()`: Manages product catalog and stock levels (in-memory CRUD)
  - `SalesHistoryProvider()`: Manages completed sales history
  - Demo-specific providers for temporary UI state only
- **Setup**: Providers are registered in `main()` via `MultiProvider` before app initialization
- Reference: [lib/main.dart](lib/main.dart)

### Routing
- **Router**: `go_router: ^14.6.2` for declarative navigation
- **Key Config**: Single router file at [lib/router/router.dart](lib/router/router.dart)
- **URL Strategy**: Uses `url_strategy: ^0.2.0` to remove `#` from web URLs (configured in `main()`)
- **No Authentication**: Direct access to all pages - no login required
- **No Transition Animations**: Use `NoTransitionPage` or custom `pageBuilder` with `Duration.zero` for instant page switching
- **Navigation Implementation**:
  - **Sidebar (Desktop)**: Uses `context.go(route)` + `navigationProvider.setCurrentRoute(route)` in `SidebarItem`
  - **Mobile Navbar (Drawer)**: Uses `context.go(route)` + `Navigator.of(context).pop()` to close drawer after navigation
  - **CRITICAL**: Always use BOTH `context.go()` for actual navigation AND provider update for UI state sync
- Routes:
  - `/` → Lector de Códigos (landing page - scanner interface)
  - `/venta-actual` → Venta Actual (PlutoGrid on desktop with current cart)
  - `/inventario` → Gestión de Inventario (PlutoGrid product catalog)
  - `/historial` → Historial de Ventas (completed sales with analytics)
  - `/reportes` → Reportes y Estadísticas (sales analytics, trends)
  - `/configuracion` → Configuración del Sistema (settings)
  - External redirect: Exit button opens `https://cbluna.com/` in same window

### Theme System
- **Corporate Professional Theme**: Enterprise financial software aesthetic
- **Color Palette**:
  - **Light Mode**:
    - Primary: `#1E3A8A` (Deep corporate blue - structure/control)
    - Primary Hover: `#2749A6`
    - Secondary: `#10B981` (Emerald green - benefit/optimization)
    - Secondary Hover: `#059669`
    - Accent: `#3B82F6` (Bright blue)
    - Success: `#10B981` (Green - savings, positive)
    - Warning: `#F59E0B` (Amber - attention needed)
    - Error: `#EF4444` (Red - losses, negative)
    - Background: `#F8FAFC` (Light gray)
    - Surface: `#FFFFFF` (White)
    - Border: `#E5E7EB` (Light border)
    - Text Primary: `#0F172A` (Dark blue-gray)
    - Text Secondary: `#475569` (Medium gray)
    - Text Disabled: `#94A3B8` (Light gray)
  - **Dark Mode**:
    - Primary: `#3B82F6` (Bright blue)
    - Primary Hover: `#60A5FA`
    - Secondary: `#34D399` (Light emerald)
    - Secondary Hover: `#10B981`
    - Accent: `#60A5FA` (Light blue)
    - Success: `#34D399`
    - Warning: `#FBBF24`
    - Error: `#F87171`
    - Background: `#0F172A` (Deep dark blue)
    - Surface: `#1E293B` (Slate)
    - Border: `#334155` (Dark border)
    - Text Primary: `#F1F5F9` (Off-white)
    - Text Secondary: `#94A3B8` (Light gray)
    - Text Disabled: `#64748B` (Muted gray)
- **Color Usage Rules**:
  - **Blue** = Structure, control, navigation, primary actions, scanner interface
  - **Green** = Success states, products added, sales completed, stock OK
  - **White/Gray** = Clarity, backgrounds, neutral elements, product cards
  - **Amber** = Warnings, low stock alerts, attention needed
  - **Red** = Errors, product not found, out of stock, negative values
- **Toggle Location**: Theme toggle button ONLY in `PageHeader` (removed from Sidebar and MobileNavbar to avoid duplicates)
- **Theme Connection**: `ThemeProvider` connected to `MaterialApp.router` via `context.watch<ThemeProvider>()` in `main.dart`
- **Storage**: Theme preference saved via `SharedPreferences` under key `__theme_mode__`
- **Font**: Uses `google_fonts: ^6.2.1` with Poppins as primary font
- **Design Elements**: 
  - Rounded borders (8-12px)
  - Elevation/shadows for depth: `BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 4))`
  - Bold text for emphasis
  - Zebra striping in tables
  - Status badges with icons

### AI Chatbot Integration (Simulated)
- **Header Button**: Icon button in PageHeader that simulates AI assistant capability
- **Icon**: `Icons.smart_toy_outlined` or similar AI icon
- **Behavior**: Opens a dialog/bottom sheet with informational message
- **Message Content**: "Este sistema puede integrar un asistente de IA para responder preguntas sobre productos, precios, stock, historial de ventas y recomendaciones en tiempo real."
- **Purpose**: Demonstrate potential AI integration without actual implementation
- **Visual**: Subtle pulse animation on icon to draw attention

### Data Layer (Mock/Hardcoded)
- **Mock Data**: All data in [lib/data/mock_data.dart](lib/data/mock_data.dart)
  - **Products**: 50-60 products with varied categories
    - Bebidas (15-18 products)
    - Snacks (10-12 products)
    - Panadería (8-10 products)
    - Lácteos (8-10 products)
    - Limpieza (6-8 products)
    - Electrónica básica (4-6 products)
    - Farmacia (4-5 products)
    - Cuidado Personal (5-7 products)
  - Each product has unique barcode/QR code
  - Mix of barcode and QR products (70% barcode, 30% QR)
  - Varied price points: $5 - $500 USD
  - Stock levels: Some products with low stock for alerts
  - **Sales History**: 30-40 completed sales (past 30 days)
  - **Current Date**: February 8, 2026
- **Currency**: USD with explicit symbol (`$ 15.00 USD`)
- **Temporal Persistence**: Users can scan products, modify quantities, complete sales during session
- **No Real Persistence**: All changes lost on page refresh/app restart
- **No Backend**: Zero API calls, zero database queries, pure in-memory operations
- **Models**: Simplified models in [lib/models/](lib/models/)

### Data Models

```dart
// Product (Producto)
class Product {
  final String id;
  final String code; // Barcode or QR code (unique identifier)
  final String name;
  final String category; // 'Bebidas', 'Snacks', 'Panadería', etc.
  final double price;
  final int stock;
  final String? imageUrl; // Optional - URL to assets/images/products/
  final String codeType; // 'barcode' | 'qr'
  final String? description;
  final String? brand;
  final String unit; // 'pza', 'kg', 'lt', 'paq'
}

// SaleItem (Item en venta)
class SaleItem {
  final String id;
  final String productId;
  final Product product;
  int quantity;
  double get subtotal => product.price * quantity;
}

// Sale (Venta completada)
class Sale {
  final String id;
  final DateTime date;
  final List<SaleItem> items;
  final double subtotal;
  final double tax; // 16% IVA in Mexico
  final double total;
  final String cashier; // Nombre del cajero (simulado)
  final String status; // 'completed' | 'cancelled'
  final int itemCount; // Total items in sale
}

// ScanResult (Resultado de escaneo)
class ScanResult {
  final String code;
  final String codeType; // 'barcode' | 'qr'
  final DateTime timestamp;
  final Product? product; // null si no se encuentra
}
```

### Sample Product Categories & Examples
```
Bebidas (15-18):
- Coca-Cola 600ml (barcode: 7501234567890)
- Agua Ciel 1.5L (barcode: 7501055300014)
- Modelo Especial 355ml (barcode: 7506105603595)
- Jugo Del Valle Naranja 1L (barcode: 7501055301813)

Snacks (10-12):
- Sabritas Adobadas 45g (barcode: 7501001102012)
- Cheetos Flamin' Hot (barcode: 7501011112223)
- Choco Krispis (barcode: 7501008400212)

Panadería (8-10):
- Pan Blanco Bimbo (barcode: 7501000111111)
- Donas Bimbo Glaseadas (barcode: 7501000123456)
- Gansito Marinela (barcode: 7501234512345)

Lácteos (8-10):
- Leche Alpura Entera 1L (barcode: 7500435001533)
- Yogurt Danone Fresa (barcode: 7501055355811)
- Queso Oaxaca Lala (barcode: 7501055350106)

Electrónica (4-6):
- Pilas Duracell AA (4 pack) (barcode: 0416628302419)
- Cable USB-C 1m (barcode: 1234567890123)
- Audífonos Bluetooth (QR: QR-AUDIO-001)
```

## Project Structure

```
lib/
├── main.dart                    # App entry, MultiProvider setup
├── data/                        # Mock/hardcoded data
│   └── mock_data.dart           # Central data hub (products, sales, etc.)
├── functions/                   # Pure utility functions
│   ├── date_format.dart         # "3 de febrero del 2026" formatting
│   ├── date_time_format.dart    # Full datetime formatting
│   ├── money_format.dart        # Currency formatting "$ 15.00 USD"
│   └── ...other utilities
├── helpers/                     # Shared utilities and constants
│   ├── constants.dart           # Breakpoints (mobileSize = 768), routes
│   ├── globals.dart             # Global keys (navigation, snackbar)
│   └── ...other helpers
├── internationalization/        # i18n with intl package (Spanish)
├── models/                      # Dart models
│   ├── product.dart
│   ├── sale_item.dart
│   ├── sale.dart
│   ├── scan_result.dart
│   └── models.dart              # Barrel file
├── pages/                       # Full-page widgets
│   ├── main_container/          # Main layout with sidebar/navbar + header
│   │   └── main_container_page.dart
│   ├── scanner/                 # Lector de Códigos (LANDING)
│   │   ├── scanner_page.dart
│   │   └── widgets/
│   │       ├── camera_simulator.dart
│   │       ├── scan_button.dart
│   │       ├── code_type_selector.dart
│   │       ├── manual_input.dart
│   │       ├── last_scanned_cards.dart
│   │       └── sale_summary_widget.dart
│   ├── current_sale/            # Venta Actual (PlutoGrid)
│   │   ├── current_sale_page.dart
│   │   └── widgets/
│   │       ├── sale_items_grid.dart (PlutoGrid desktop)
│   │       ├── sale_items_list.dart (Mobile cards)
│   │       ├── sale_totals.dart
│   │       └── sale_actions.dart
│   ├── inventory/               # Gestión de Inventario
│   │   ├── inventory_page.dart
│   │   └── widgets/
│   │       ├── product_grid.dart (PlutoGrid desktop)
│   │       ├── product_cards.dart (Mobile)
│   │       ├── product_form.dart
│   │       └── stock_alerts.dart
│   ├── sales_history/           # Historial de Ventas
│   │   ├── sales_history_page.dart
│   │   └── widgets/
│   │       ├── sales_pluto_grid.dart
│   │       ├── sale_detail_dialog.dart
│   │       └── sales_filters.dart
│   ├── reports/                 # Reportes y Estadísticas
│   │   ├── reports_page.dart
│   │   └── widgets/
│   │       ├── sales_by_category_chart.dart
│   │       ├── daily_sales_chart.dart
│   │       ├── top_products_chart.dart
│   │       └── kpi_cards.dart
│   ├── configuracion/           # Configuración del Sistema
│   │   ├── configuracion_page.dart
│   │   └── widgets/
│   └── page_not_found/          # 404 fallback
│       └── page_not_found.dart
├── providers/                   # ChangeNotifier providers
│   ├── navigation_provider.dart
│   ├── theme_provider.dart
│   ├── scanner_provider.dart
│   ├── cart_provider.dart
│   ├── inventory_provider.dart
│   └── sales_history_provider.dart
├── router/                      # GoRouter configuration
│   └── router.dart
├── theme/                       # Theme definitions
│   └── theme.dart               # AppTheme with light/dark modes
└── widgets/                     # Global reusable UI components
    ├── sidebar/
    │   ├── sidebar.dart
    │   └── sidebar_item.dart
    ├── navbar/
    │   └── mobile_navbar.dart
    ├── header/
    │   └── page_header.dart
    ├── chatbot/
    │   └── ai_assistant_dialog.dart
    ├── kpi_card.dart
    ├── status_badge.dart
    ├── product_card.dart
    └── charts/
        ├── line_chart_widget.dart
        ├── pie_chart_widget.dart
        └── bar_chart_widget.dart
```

## Critical Dependencies & Integration Points

### UI Libraries
- **pluto_grid: ^8.0.0**: Data tables for desktop with `PlutoLazyPagination` (15 rows per page)
- **fl_chart: ^0.69.0**: Charts for reports (line, pie, bar)
- **google_fonts: ^6.2.1**: Typography via Poppins font
- **provider: ^6.1.1**: State management
- **go_router: ^14.6.2**: Navigation and routing
- **shared_preferences: ^2.2.2**: Theme mode persistence only
- **url_launcher: ^6.2.0**: For opening https://cbluna.com/ in same window

### Scanning & Image
- **image_picker: ^1.1.2**: For image upload from gallery (mobile web)
- **google_mlkit_barcode_scanning: ^0.12.0**: ML Kit for barcode/QR detection from uploaded images
- **flutter_animate: ^4.2.0**: Animations for scanning feedback

### Demo-Specific
- **No external services**: All third-party services removed
- **No authentication**: Direct access to all pages
- **Temporal persistence**: CRUD operations work in-memory during session
- **Responsive Design**:
  - Desktop (>768px): PlutoGrid tables, collapsible sidebar
  - Mobile (≤768px): Card layouts, hamburger navbar
- **PlutoGrid Configuration**:
  - Use `PlutoLazyPagination` with `pageSizeToMove: 15` for pagination
  - Pass `rows: []` to PlutoGrid (empty) - data loaded via `fetch` callback
  - Add `ValueKey` with `themeMode` to force rebuild on theme change
- **Date Format**: Spanish locale
  - **Full DateTime**: "3 de febrero del 2026 a las 13:30"
  - **Date only**: "3 de febrero del 2026"
- **Money Format**: `$ 15.00 USD` (explicit currency symbol and code)
- **Exit Button**: "Salir de la Demo" - Redirects to https://cbluna.com/ in same window

### Scanning Strategy (Hybrid Approach)
**Desktop (Chrome/Edge):**
- Simulated scanning with animated camera interface
- Product selector dropdown for demo purposes
- Manual code input field
- "Scan" button triggers simulated detection
- Visual feedback: scanning animation (2-3 seconds) → product found card → add to cart

**Mobile Web (Smartphone browsers):**
- Same simulation as desktop
- **PLUS**: Image upload button (`image_picker`)
- User can upload photo of barcode/QR from gallery
- ML Kit processes image and extracts code
- Matching product added to cart
- Fallback: manual code input if detection fails

## Important Conventions

### Naming & Organization
- **Files**: `snake_case.dart` for files, PascalCase for classes, camelCase for variables
- **Imports**: Group as (1) dart:, (2) package:flutter, (3) package:third_party, (4) relative imports
- **Constants**: SCREAMING_SNAKE_CASE for constants

### State Updates
- **Never mutate**: Always create new instances or use `notifyListeners()` in ChangeNotifiers
- **Build context usage**: Pass context when needed for theme/localization, avoid storing globally
- **Disposal**: Remember to dispose listeners/controllers in `dispose()` methods

### Error Handling
- **No network errors**: No API calls to fail
- **UI feedback**: Use SnackBar for user messages
- **Validation**: Client-side only (email format, required fields, numeric validation)

## Build & Deployment

### Commands
```bash
# Clean & prepare
flutter clean && flutter pub get

# Web deployment (ALWAYS use this)
flutter run -d chrome

# Web build for production
flutter build web --release
# Output: build/web/

# Mobile builds (optional)
flutter build apk --release      # Android
flutter build ios --release      # iOS
```

## Pages Overview

### 1. Lector de Códigos (`/` - Landing Page)
**Purpose**: Main scanning interface - the heart of the POS system

**Desktop Layout:**
- Code type selector (Barcode | QR) with toggle buttons
- Camera simulator window (animated GIF/Lottie showing scanning action)
- Large "Escanear Producto" button
- Manual code input field (for keyboard entry)
- "Últimos 3 escaneados" section with dismissible product cards
- Running total display
- "Ver ticket completo" button linking to Venta Actual

**Mobile Layout:**
- Simplified vertical layout
- Camera simulator full-width
- Scan button + Upload photo button (image_picker)
- Manual input
- Last 3 products in cards below
- Sticky bottom bar with total + "Ver ticket" button

**Interactions:**
- Scan triggers 2-3 second animation
- Product found shows toast/snackbar + card appears
- Product automatically added to cart (CartProvider)
- Duplicate scans increment quantity
- Sound/haptic feedback on successful scan

### 2. Venta Actual (`/venta-actual`)
**Purpose**: Current cart/ticket management

**Desktop (PlutoGrid):**
- Columns: Producto | Código | Precio Unit. | Cantidad | Subtotal | [Acciones]
- Editable quantity field
- Delete button per row
- Bottom summary panel:
  - Subtotal
  - IVA (16%)
  - Total
- Action buttons:
  - "← Seguir Escaneando" (back to scanner)
  - "🗑️ Vaciar Ticket" (clear all, with confirmation)
  - "✅ Finalizar Venta" (complete sale, show receipt)

**Mobile:**
- Card list with swipe-to-delete
- Quantity steppers (+/-)
- Sticky bottom summary
- Same action buttons

### 3. Inventario (`/inventario`)
**Purpose**: Product catalog management

**Desktop (PlutoGrid):**
- Columns: Código | Producto | Categoría | Precio | Stock | Estado | [Acciones]
- Filters: Category dropdown, search bar, stock status
- "Agregar Producto" button (opens form dialog)
- Edit/View buttons per row
- Stock status badges: OK (green) | Bajo (amber) | Agotado (red)

**Mobile:**
- Product cards grid (2 columns)
- Filters at top
- FAB for add new product

**Stock Alerts Section:**
- Separate widget showing products with low stock (<10 units)
- Red/amber badges
- Quick actions to reorder (simulated)

### 4. Historial de Ventas (`/historial`)
**Purpose**: Completed sales tracking

**Desktop (PlutoGrid):**
- Columns: # Ticket | Fecha | Hora | # Productos | Subtotal | IVA | Total | Cajero | [Acciones]
- Date range picker for filtering
- Export buttons (PDF/Excel - simulated)
- View details button opens dialog with full receipt

**Mobile:**
- Sale cards with summary info
- Tap to expand full details
- Date filter at top

### 5. Reportes y Estadísticas (`/reportes`)
**Purpose**: Sales analytics and insights

**KPI Cards** (top row):
- Ventas del Día: $X,XXX.XX USD
- Productos Vendidos: XXX unidades
- Ticket Promedio: $XXX.XX USD
- Categoría Top: [Nombre]

**Charts (FL Chart):**
- Line chart: Ventas por día (last 30 days)
- Pie chart: Ventas por categoría
- Bar chart: Top 10 productos más vendidos
- Horizontal bar: Ventas por hora del día

**Filters:**
- Date range selector
- Category filter
- Export buttons

### 6. Configuración (`/configuracion`)
**Purpose**: System settings

**Sections:**
- General:
  - Store name (read-only: "CBLuna Demo Store")
  - Currency: USD
  - Tax rate: 16.00% (IVA)
- Receipt:
  - Print after sale: Toggle
  - Include logo: Toggle
  - Footer message: Text field
- Scanner:
  - Auto-add to cart: Toggle
  - Beep on scan: Toggle
  - Vibrate on scan (mobile): Toggle

## PlutoGrid Design Standards

### Container & Borders
```dart
Container(
  decoration: BoxDecoration(
    color: theme.surface,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: theme.border, width: 1),
    boxShadow: [
      BoxShadow(
        color: theme.textPrimary.withOpacity(0.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: PlutoGrid(...),
  ),
)
```

### Column Auto-Sizing
```dart
configuration: PlutoGridConfiguration(
  columnSize: const PlutoGridColumnSizeConfig(
    autoSizeMode: PlutoAutoSizeMode.scale,
    resizeMode: PlutoResizeMode.normal,
  ),
)
```

### Money Column Renderer
```dart
renderer: (ctx) {
  final amount = ctx.cell.value as double;
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: theme.success.withOpacity(0.1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      '\$ ${amount.toStringAsFixed(2)} USD',
      style: TextStyle(
        color: theme.success,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
```

### Stock Status Badge Renderer
```dart
renderer: (ctx) {
  final stock = ctx.cell.value as int;
  Color color;
  String label;
  
  if (stock > 10) {
    color = theme.success;
    label = 'OK';
  } else if (stock > 0) {
    color = theme.warning;
    label = 'Bajo';
  } else {
    color = theme.error;
    label = 'Agotado';
  }
  
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color, width: 1),
    ),
    child: Text(
      label,
      style: TextStyle(
        color: color,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    ),
  );
}
```

## Quick Links
- **Demo Purpose**: Showcase CBLuna's POS and barcode/QR scanning capabilities
- **Business Context**: Modern retail store/supermarket operations
- **Design System**: Professional blue/green palette with clean, modern aesthetic
- **Key Features**: Barcode/QR scanning, inventory management, sales tracking, real-time analytics
- **Target Audience**: Retail managers, store owners, IT directors evaluating POS solutions
- **Main Site**: https://cbluna.com/ (exit button destination)

---

## 🚀 PLAN DE ACCIÓN POR FASES

### FASE 1: Fundamentos y Configuración Base
### FASE 1: Fundamentos y Configuración Base
**Objetivo**: Establecer la estructura del proyecto y configuración inicial

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 1.1 | Actualizar `pubspec.yaml` con dependencias correctas | `pubspec.yaml` |
| 1.2 | Crear sistema de temas (Light/Dark) | `lib/theme/theme.dart` |
| 1.3 | Crear constantes y helpers | `lib/helpers/constants.dart`, `globals.dart` |
| 1.4 | Crear funciones utilitarias | `lib/functions/` (date, money) |
| 1.5 | Crear modelos de datos | `lib/models/` (Product, SaleItem, Sale, ScanResult) |
| 1.6 | Crear mock data completo (50-60 productos) | `lib/data/mock_data.dart` |

### FASE 2: Providers y Estado
**Objetivo**: Implementar la gestión de estado

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 2.1 | NavigationProvider | `lib/providers/navigation_provider.dart` |
| 2.2 | ThemeProvider (con persistencia) | `lib/providers/theme_provider.dart` |
| 2.3 | ScannerProvider (escaneo y últimos productos) | `lib/providers/scanner_provider.dart` |
| 2.4 | CartProvider (venta actual) | `lib/providers/cart_provider.dart` |
| 2.5 | InventoryProvider (catálogo CRUD) | `lib/providers/inventory_provider.dart` |
| 2.6 | SalesHistoryProvider (ventas completadas) | `lib/providers/sales_history_provider.dart` |

### FASE 3: Infraestructura de UI
**Objetivo**: Crear componentes globales reutilizables

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 3.1 | Router con todas las rutas | `lib/router/router.dart` |
| 3.2 | MainContainer (layout principal) | `lib/pages/main_container/` |
| 3.3 | Sidebar (desktop, colapsable) | `lib/widgets/sidebar/` |
| 3.4 | MobileNavbar (hamburger menu) | `lib/widgets/navbar/` |
| 3.5 | PageHeader (con toggle tema + chatbot) | `lib/widgets/header/` |
| 3.6 | AI Assistant Dialog (simulado) | `lib/widgets/chatbot/` |
| 3.7 | KPI Card widget | `lib/widgets/kpi_card.dart` |
| 3.8 | Status Badge widget | `lib/widgets/status_badge.dart` |
| 3.9 | Product Card widget | `lib/widgets/product_card.dart` |
| 3.10 | Main.dart con MultiProvider | `lib/main.dart` |

### FASE 4: Lector de Códigos (Landing Page)
**Objetivo**: Página principal de escaneo - corazón del sistema

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 4.1 | Scanner page base | `lib/pages/scanner/scanner_page.dart` |
| 4.2 | Camera simulator widget | `lib/pages/scanner/widgets/camera_simulator.dart` |
| 4.3 | Scan button + animations | `lib/pages/scanner/widgets/scan_button.dart` |
| 4.4 | Code type selector (Barcode/QR) | `lib/pages/scanner/widgets/code_type_selector.dart` |
| 4.5 | Manual input field | `lib/pages/scanner/widgets/manual_input.dart` |
| 4.6 | Last scanned cards (últimos 3) | `lib/pages/scanner/widgets/last_scanned_cards.dart` |
| 4.7 | Sale summary widget (total + button) | `lib/pages/scanner/widgets/sale_summary_widget.dart` |

### FASE 5: Venta Actual (Ticket)
**Objetivo**: Gestión del carrito/ticket actual

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 5.1 | Current Sale page base | `lib/pages/current_sale/current_sale_page.dart` |
| 5.2 | Sale items PlutoGrid (desktop) | `lib/pages/current_sale/widgets/sale_items_grid.dart` |
| 5.3 | Sale items list (mobile cards) | `lib/pages/current_sale/widgets/sale_items_list.dart` |
| 5.4 | Sale totals widget | `lib/pages/current_sale/widgets/sale_totals.dart` |
| 5.5 | Sale actions (vaciar, finalizar) | `lib/pages/current_sale/widgets/sale_actions.dart` |

### FASE 6: Inventario
**Objetivo**: Gestión de catálogo de productos

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 6.1 | Inventory page base | `lib/pages/inventory/inventory_page.dart` |
| 6.2 | Product PlutoGrid (desktop) | `lib/pages/inventory/widgets/product_grid.dart` |
| 6.3 | Product cards (mobile) | `lib/pages/inventory/widgets/product_cards.dart` |
| 6.4 | Product form (crear/editar) | `lib/pages/inventory/widgets/product_form.dart` |
| 6.5 | Stock alerts widget | `lib/pages/inventory/widgets/stock_alerts.dart` |

### FASE 7: Historial de Ventas
**Objetivo**: Consulta de ventas completadas

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 7.1 | Sales History page base | `lib/pages/sales_history/sales_history_page.dart` |
| 7.2 | Sales PlutoGrid | `lib/pages/sales_history/widgets/sales_pluto_grid.dart` |
| 7.3 | Sale detail dialog | `lib/pages/sales_history/widgets/sale_detail_dialog.dart` |
| 7.4 | Sales filters (fecha, cajero) | `lib/pages/sales_history/widgets/sales_filters.dart` |

### FASE 8: Reportes y Estadísticas
**Objetivo**: Analytics y visualización

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 8.1 | Reports page base | `lib/pages/reports/reports_page.dart` |
| 8.2 | KPI Cards section | `lib/pages/reports/widgets/kpi_cards.dart` |
| 8.3 | Sales by category chart (FL Chart) | `lib/pages/reports/widgets/sales_by_category_chart.dart` |
| 8.4 | Daily sales chart (line) | `lib/pages/reports/widgets/daily_sales_chart.dart` |
| 8.5 | Top products chart (bar) | `lib/pages/reports/widgets/top_products_chart.dart` |

### FASE 9: Configuración
**Objetivo**: Parámetros del sistema

| Paso | Descripción | Archivos |
|------|-------------|----------|
| 9.1 | Configuración page | `lib/pages/configuracion/configuracion_page.dart` |

### FASE 10: Pulido Final
**Objetivo**: Refinamiento y testing

| Paso | Descripción |
|------|-------------|
| 10.1 | Page Not Found (404) |
| 10.2 | Responsive testing (desktop/mobile) |
| 10.3 | Theme toggle testing (light/dark) |
| 10.4 | Scanning flow testing (simulated + upload) |
| 10.5 | CRUD operations testing (products, sales) |
| 10.6 | Build web production |

---

## Resumen de Fases

| Fase | Nombre | Archivos Aprox. | Prioridad |
|------|--------|-----------------|-----------|
| 1 | Fundamentos | 10-12 | 🔴 Crítica |
| 2 | Providers | 6 | 🔴 Crítica |
| 3 | UI Infrastructure | 10-11 | 🔴 Crítica |
| 4 | Lector (Landing) | 7 | 🟠 Alta |
| 5 | Venta Actual | 5 | 🟠 Alta |
| 6 | Inventario | 5 | 🟠 Alta |
| 7 | Historial | 4 | 🟡 Media |
| 8 | Reportes | 5 | 🟡 Media |
| 9 | Configuración | 1 | 🟢 Baja |
| 10 | Pulido | - | 🟢 Baja |

**Total estimado**: ~55-60 archivos nuevos/modificados

---

## Flujo de Usuario Completo (Demo Guiada)

1. **Inicio** → Usuario entra al sistema, ve simulador de cámara activo
2. **Escaneo simulado** → Selecciona tipo (Barcode/QR), hace clic en "Escanear"
3. **Animación** → Loading 2-3 seg → "¡Producto detectado!"
4. **Feedback visual** → Card con producto aparece en "Últimos 3"
5. **Auto-agregado** → Producto se suma automáticamente a Venta Actual
6. **Contador actualizado** → Total y cantidad de items actualizados
7. **Continuar escaneando** → Usuario puede escanear más productos sin cambiar de pantalla
8. **Ver ticket** → Botón "Ver ticket completo" → Navega a Venta Actual (PlutoGrid)
9. **Editar cantidades** → En PlutoGrid puede editar/eliminar items
10. **Finalizar venta** → Botón "Finalizar Venta" → Muestra resumen → Venta guardada en Historial
11. **Nuevo ciclo** → Usuario regresa al Lector para nueva venta

### Puntos Clave de Experiencia
- **Sin rupturas mentales**: Escanear NO cambia de pantalla
- **PlutoGrid solo en ticket**: No en la pantalla principal
- **Mobile friendly**: Upload foto + simulación
- **Feedback inmediato**: Animaciones, sonidos, notificaciones
- **Datos realistas**: 50+ productos mexicanos reales
