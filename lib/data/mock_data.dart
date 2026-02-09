import 'package:lector_codigos_barra_demo/models/models.dart';
import 'package:lector_codigos_barra_demo/helpers/constants.dart';

/// Datos mockeados para el sistema POS
/// Fecha actual del sistema: 8 de febrero del 2026
class MockData {
  static final DateTime currentDate = DateTime(2026, 2, 8);

  /// Lista completa de productos (69 items - 8 categorías)
  static final List<Product> products = [
    // ====== BEBIDAS (18 productos) ======
    Product(
      id: 'prod-001',
      code: '7501234567890',
      name: 'Coca-Cola Original 600ml',
      category: ProductCategories.bebidas,
      price: 15.00,
      stock: 45,
      codeType: 'barcode',
      description: 'Refresco de cola sabor original',
      brand: 'Coca-Cola',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-002',
      code: '7501055300014',
      name: 'Agua Ciel Natural 1.5L',
      category: ProductCategories.bebidas,
      price: 12.00,
      stock: 120,
      codeType: 'barcode',
      description: 'Agua purificada natural',
      brand: 'Ciel',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-003',
      code: '7506105603595',
      name: 'Cerveza Modelo Especial 355ml',
      category: ProductCategories.bebidas,
      price: 22.00,
      stock: 60,
      codeType: 'barcode',
      description: 'Cerveza tipo pilsner',
      brand: 'Modelo',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-004',
      code: '7501055301813',
      name: 'Jugo Del Valle Naranja 1L',
      category: ProductCategories.bebidas,
      price: 28.00,
      stock: 35,
      codeType: 'barcode',
      description: 'Jugo de naranja natural',
      brand: 'Del Valle',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-005',
      code: '7501055355729',
      name: 'Bonafont Natural 1L',
      category: ProductCategories.bebidas,
      price: 10.00,
      stock: 90,
      codeType: 'barcode',
      description: 'Agua purificada',
      brand: 'Bonafont',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-006',
      code: '7501055364318',
      name: 'Powerade Montaña Frutal 500ml',
      category: ProductCategories.bebidas,
      price: 18.00,
      stock: 40,
      codeType: 'barcode',
      description: 'Bebida isotónica',
      brand: 'Powerade',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-007',
      code: '7501055399017',
      name: 'Fanta Naranja 600ml',
      category: ProductCategories.bebidas,
      price: 14.00,
      stock: 55,
      codeType: 'barcode',
      description: 'Refresco sabor naranja',
      brand: 'Fanta',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-008',
      code: '7501055307890',
      name: 'Sprite Lima Limón 600ml',
      category: ProductCategories.bebidas,
      price: 14.00,
      stock: 50,
      codeType: 'barcode',
      description: 'Refresco de lima-limón',
      brand: 'Sprite',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-009',
      code: '7506174900012',
      name: 'Cerveza Corona Extra 355ml',
      category: ProductCategories.bebidas,
      price: 24.00,
      stock: 48,
      codeType: 'barcode',
      description: 'Cerveza lager mexicana',
      brand: 'Corona',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-010',
      code: '7501055300878',
      name: 'Café Nescafé Clásico 100g',
      category: ProductCategories.bebidas,
      price: 65.00,
      stock: 25,
      codeType: 'barcode',
      description: 'Café soluble',
      brand: 'Nescafé',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-011',
      code: '7501055363243',
      name: 'Té Lipton Yellow Label 25 bolsitas',
      category: ProductCategories.bebidas,
      price: 45.00,
      stock: 18,
      codeType: 'barcode',
      description: 'Té negro en bolsitas',
      brand: 'Lipton',
      unit: ProductUnits.caja,
    ),
    Product(
      id: 'prod-012',
      code: '7501234500123',
      name: 'Red Bull Energy Drink 250ml',
      category: ProductCategories.bebidas,
      price: 35.00,
      stock: 30,
      codeType: 'barcode',
      description: 'Bebida energizante',
      brand: 'Red Bull',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-013',
      code: '7506174500789',
      name: 'Tecate Original 355ml',
      category: ProductCategories.bebidas,
      price: 20.00,
      stock: 42,
      codeType: 'barcode',
      description: 'Cerveza lager',
      brand: 'Tecate',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-014',
      code: '7501055308012',
      name: 'Jugos Del Valle Manzana 1L',
      category: ProductCategories.bebidas,
      price: 28.00,
      stock: 28,
      codeType: 'barcode',
      description: 'Jugo de manzana',
      brand: 'Del Valle',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-015',
      code: '7501055364325',
      name: 'Gatorade Naranja 500ml',
      category: ProductCategories.bebidas,
      price: 18.00,
      stock: 35,
      codeType: 'barcode',
      description: 'Bebida deportiva rehidratante',
      brand: 'Gatorade',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-016',
      code: '7506105600013',
      name: 'Cerveza Victoria 355ml',
      category: ProductCategories.bebidas,
      price: 22.00,
      stock: 38,
      codeType: 'barcode',
      description: 'Cerveza vienna',
      brand: 'Victoria',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-017',
      code: '7501055399024',
      name: 'Manzanita Sol 600ml',
      category: ProductCategories.bebidas,
      price: 14.00,
      stock: 45,
      codeType: 'barcode',
      description: 'Refresco sabor manzana',
      brand: 'Manzanita Sol',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-018',
      code: '7501055300021',
      name: 'Agua Ciel Mineralizada 600ml',
      category: ProductCategories.bebidas,
      price: 8.00,
      stock: 80,
      codeType: 'barcode',
      description: 'Agua con minerales',
      brand: 'Ciel',
      unit: ProductUnits.pieza,
    ),

    // ====== SNACKS (12 productos) ======
    Product(
      id: 'prod-019',
      code: '7501001102012',
      name: 'Sabritas Adobadas 45g',
      category: ProductCategories.snacks,
      price: 18.00,
      stock: 75,
      codeType: 'barcode',
      description: 'Papas fritas sabor adobado',
      brand: 'Sabritas',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-020',
      code: '7501011112223',
      name: 'Cheetos Flamin Hot 45g',
      category: ProductCategories.snacks,
      price: 18.00,
      stock: 68,
      codeType: 'barcode',
      description: 'Snack de queso picante',
      brand: 'Cheetos',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-021',
      code: '7501008400212',
      name: 'Choco Krispis 400g',
      category: ProductCategories.snacks,
      price: 55.00,
      stock: 20,
      codeType: 'barcode',
      description: 'Cereal de arroz con chocolate',
      brand: 'Kelloggs',
      unit: ProductUnits.caja,
    ),
    Product(
      id: 'prod-022',
      code: '7501001103019',
      name: 'Doritos Nacho 45g',
      category: ProductCategories.snacks,
      price: 18.00,
      stock: 85,
      codeType: 'barcode',
      description: 'Totopos de maíz sabor queso',
      brand: 'Doritos',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-023',
      code: '7501001100015',
      name: 'Ruffles Queso 45g',
      category: ProductCategories.snacks,
      price: 18.00,
      stock: 62,
      codeType: 'barcode',
      description: 'Papas con textura sabor queso',
      brand: 'Ruffles',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-024',
      code: '7501234545454',
      name: 'Takis Fuego 62g',
      category: ProductCategories.snacks,
      price: 20.00,
      stock: 90,
      codeType: 'barcode',
      description: 'Totopos enrollados picantes',
      brand: 'Takis',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-025',
      code: '7501011115019',
      name: 'Fritos Sal y Limón 45g',
      category: ProductCategories.snacks,
      price: 16.00,
      stock: 55,
      codeType: 'barcode',
      description: 'Hojuelas de maíz',
      brand: 'Fritos',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-026',
      code: '7501234524567',
      name: 'Cacahuates Japoneses 100g',
      category: ProductCategories.snacks,
      price: 24.00,
      stock: 40,
      codeType: 'barcode',
      description: 'Cacahuates cubiertos estilo japonés',
      brand: 'Nipón',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-027',
      code: '7501001106019',
      name: 'Tostitos Salsa Verde 45g',
      category: ProductCategories.snacks,
      price: 18.00,
      stock: 48,
      codeType: 'barcode',
      description: 'Totopos de maíz sabor salsa verde',
      brand: 'Tostitos',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-028',
      code: '7501008408765',
      name: 'Zucaritas 300g',
      category: ProductCategories.snacks,
      price: 48.00,
      stock: 22,
      codeType: 'barcode',
      description: 'Cereal de maíz azucarado',
      brand: 'Kelloggs',
      unit: ProductUnits.caja,
    ),
    Product(
      id: 'prod-029',
      code: '7501234509876',
      name: 'Palomitas Popcorn Time 90g',
      category: ProductCategories.snacks,
      price: 22.00,
      stock: 35,
      codeType: 'barcode',
      description: 'Palomitas de microondas mantequilla',
      brand: 'Popcorn Time',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-030',
      code: '7501011118765',
      name: 'Crujitos Queso 45g',
      category: ProductCategories.snacks,
      price: 16.00,
      stock: 58,
      codeType: 'barcode',
      description: 'Snack de maíz horneado',
      brand: 'Crujitos',
      unit: ProductUnits.pieza,
    ),

    // ====== PANADERÍA (10 productos) ======
    Product(
      id: 'prod-031',
      code: '7501000111111',
      name: 'Pan Blanco Grande Bimbo',
      category: ProductCategories.panaderia,
      price: 38.00,
      stock: 30,
      codeType: 'barcode',
      description: 'Pan de caja blanco',
      brand: 'Bimbo',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-032',
      code: '7501000123456',
      name: 'Donas Bimbo Glaseadas 4 pzas',
      category: ProductCategories.panaderia,
      price: 32.00,
      stock: 25,
      codeType: 'barcode',
      description: 'Donas con cobertura de azúcar',
      brand: 'Bimbo',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-033',
      code: '7501234512345',
      name: 'Gansito Marinela',
      category: ProductCategories.panaderia,
      price: 12.00,
      stock: 95,
      codeType: 'barcode',
      description: 'Pastelito con chocolate y crema',
      brand: 'Marinela',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-034',
      code: '7501000118765',
      name: 'Roles de Canela Bimbo 5 pzas',
      category: ProductCategories.panaderia,
      price: 35.00,
      stock: 18,
      codeType: 'barcode',
      description: 'Roles dulces con canela',
      brand: 'Bimbo',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-035',
      code: '7501234514567',
      name: 'Chocoroles Marinela 4 pzas',
      category: ProductCategories.panaderia,
      price: 28.00,
      stock: 42,
      codeType: 'barcode',
      description: 'Rollos de chocolate',
      brand: 'Marinela',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-036',
      code: '7501000112345',
      name: 'Pan Integral Bimbo',
      category: ProductCategories.panaderia,
      price: 42.00,
      stock: 28,
      codeType: 'barcode',
      description: 'Pan de caja integral',
      brand: 'Bimbo',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-037',
      code: '7501234516789',
      name: 'Príncipe Marinela 6 pzas',
      category: ProductCategories.panaderia,
      price: 22.00,
      stock: 52,
      codeType: 'barcode',
      description: 'Galletas de chocolate rellenas',
      brand: 'Marinela',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-038',
      code: '7501000119876',
      name: 'Chocotorro Bimbo',
      category: ProductCategories.panaderia,
      price: 14.00,
      stock: 38,
      codeType: 'barcode',
      description: 'Pastelito de chocolate',
      brand: 'Bimbo',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-039',
      code: '7501234501234',
      name: 'Conchas Surtidas Bimbo 6 pzas',
      category: ProductCategories.panaderia,
      price: 36.00,
      stock: 20,
      codeType: 'barcode',
      description: 'Pan dulce estilo concha',
      brand: 'Bimbo',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-040',
      code: '7501234519876',
      name: 'Sponch Marinela',
      category: ProductCategories.panaderia,
      price: 12.00,
      stock: 65,
      codeType: 'barcode',
      description: 'Pastelito sabor fresa',
      brand: 'Marinela',
      unit: ProductUnits.pieza,
    ),

    // ====== LÁCTEOS (8 productos) ======
    Product(
      id: 'prod-041',
      code: '7500435001533',
      name: 'Leche Alpura Entera 1L',
      category: ProductCategories.lacteos,
      price: 24.00,
      stock: 50,
      codeType: 'barcode',
      description: 'Leche ultrapasteurizada',
      brand: 'Alpura',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-042',
      code: '7501055355811',
      name: 'Yogurt Danone Fresa 4 pzas',
      category: ProductCategories.lacteos,
      price: 32.00,
      stock: 35,
      codeType: 'barcode',
      description: 'Yogurt bebible sabor fresa',
      brand: 'Danone',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-043',
      code: '7501055350106',
      name: 'Queso Oaxaca Lala 400g',
      category: ProductCategories.lacteos,
      price: 68.00,
      stock: 18,
      codeType: 'barcode',
      description: 'Queso tipo Oaxaca',
      brand: 'Lala',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-044',
      code: '7500435002345',
      name: 'Leche Alpura Deslactosada 1L',
      category: ProductCategories.lacteos,
      price: 28.00,
      stock: 32,
      codeType: 'barcode',
      description: 'Leche sin lactosa',
      brand: 'Alpura',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-045',
      code: '7501055351234',
      name: 'Crema Lala 200ml',
      category: ProductCategories.lacteos,
      price: 22.00,
      stock: 28,
      codeType: 'barcode',
      description: 'Crema ácida',
      brand: 'Lala',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-046',
      code: '7501055356789',
      name: 'Yogurt Griego Danone Natural 150g',
      category: ProductCategories.lacteos,
      price: 18.00,
      stock: 40,
      codeType: 'barcode',
      description: 'Yogurt griego estilo natural',
      brand: 'Danone',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-047',
      code: '7500435003456',
      name: 'Leche Alpura Light 1L',
      category: ProductCategories.lacteos,
      price: 26.00,
      stock: 38,
      codeType: 'barcode',
      description: 'Leche descremada',
      brand: 'Alpura',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-048',
      code: '7501055352345',
      name: 'Queso Panela Lala 450g',
      category: ProductCategories.lacteos,
      price: 55.00,
      stock: 22,
      codeType: 'barcode',
      description: 'Queso fresco tipo panela',
      brand: 'Lala',
      unit: ProductUnits.pieza,
    ),

    // ====== LIMPIEZA (6 productos) ======
    Product(
      id: 'prod-049',
      code: '0416628302419',
      name: 'Jabón Líquido Palmolive 500ml',
      category: ProductCategories.limpieza,
      price: 35.00,
      stock: 25,
      codeType: 'barcode',
      description: 'Jabón líquido para trastes',
      brand: 'Palmolive',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-050',
      code: '7501032900123',
      name: 'Cloro Cloralex 1L',
      category: ProductCategories.limpieza,
      price: 28.00,
      stock: 30,
      codeType: 'barcode',
      description: 'Blanqueador y desinfectante',
      brand: 'Cloralex',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-051',
      code: '7501001123456',
      name: 'Fabuloso Lavanda 1L',
      category: ProductCategories.limpieza,
      price: 32.00,
      stock: 28,
      codeType: 'barcode',
      description: 'Limpiador multiusos',
      brand: 'Fabuloso',
      unit: ProductUnits.litro,
    ),
    Product(
      id: 'prod-052',
      code: '7506339341010',
      name: 'Papel Higiénico Suavel 12 rollos',
      category: ProductCategories.limpieza,
      price: 85.00,
      stock: 15,
      codeType: 'barcode',
      description: 'Papel higiénico blanco',
      brand: 'Suavel',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-053',
      code: '7506195192160',
      name: 'Servilletas Pétalo 200 hojas',
      category: ProductCategories.limpieza,
      price: 28.00,
      stock: 35,
      codeType: 'barcode',
      description: 'Servilletas de papel',
      brand: 'Pétalo',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-054',
      code: '7501032901234',
      name: 'Pinol Original 1L',
      category: ProductCategories.limpieza,
      price: 30.00,
      stock: 22,
      codeType: 'barcode',
      description: 'Limpiador desinfectante',
      brand: 'Pinol',
      unit: ProductUnits.litro,
    ),

    // ====== ELECTRÓNICA (4 productos con QR) ======
    Product(
      id: 'prod-055',
      code: 'QR-PILAS-AA-001',
      name: 'Pilas Duracell AA (4 pack)',
      category: ProductCategories.electronica,
      price: 85.00,
      stock: 18,
      codeType: 'qr',
      description: 'Pilas alcalinas AA',
      brand: 'Duracell',
      unit: ProductUnits.paquete,
    ),
    Product(
      id: 'prod-056',
      code: 'QR-CABLE-USB-001',
      name: 'Cable USB-C 1m',
      category: ProductCategories.electronica,
      price: 120.00,
      stock: 8,
      codeType: 'qr',
      description: 'Cable de carga USB-C',
      brand: 'Genérico',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-057',
      code: 'QR-AUDIO-001',
      name: 'Audífonos Bluetooth BT-500',
      category: ProductCategories.electronica,
      price: 350.00,
      stock: 5,
      codeType: 'qr',
      description: 'Audífonos inalámbricos',
      brand: 'Tech Pro',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-058',
      code: 'QR-POWER-BANK-001',
      name: 'Power Bank 10000mAh',
      category: ProductCategories.electronica,
      price: 280.00,
      stock: 7,
      codeType: 'qr',
      description: 'Batería portátil para dispositivos',
      brand: 'Tech Pro',
      unit: ProductUnits.pieza,
    ),

    // ====== FARMACIA (5 productos) ======
    Product(
      id: 'prod-059',
      code: '7501318101234',
      name: 'Paracetamol 500mg 20 tabletas',
      category: ProductCategories.farmacia,
      price: 45.00,
      stock: 12,
      codeType: 'barcode',
      description: 'Analgésico y antipirético',
      brand: 'Genérico',
      unit: ProductUnits.caja,
    ),
    Product(
      id: 'prod-060',
      code: '7501318102345',
      name: 'Vitamina C 1000mg 30 tabletas',
      category: ProductCategories.farmacia,
      price: 135.00,
      stock: 15,
      codeType: 'barcode',
      description: 'Suplemento vitamínico',
      brand: 'Redoxón',
      unit: ProductUnits.caja,
    ),
    Product(
      id: 'prod-061',
      code: '7501318103456',
      name: 'Gel Antibacterial 250ml',
      category: ProductCategories.farmacia,
      price: 28.00,
      stock: 42,
      codeType: 'barcode',
      description: 'Desinfectante de manos',
      brand: 'Sanitas',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-062',
      code: '7501318104567',
      name: 'Curitas Surtidas 50 pzas',
      category: ProductCategories.farmacia,
      price: 38.00,
      stock: 22,
      codeType: 'barcode',
      description: 'Apósitos adhesivos',
      brand: 'Curad',
      unit: ProductUnits.caja,
    ),
    Product(
      id: 'prod-063',
      code: '7501318105678',
      name: 'Ibuprofeno 400mg 20 tabletas',
      category: ProductCategories.farmacia,
      price: 52.00,
      stock: 18,
      codeType: 'barcode',
      description: 'Antiinflamatorio',
      brand: 'Genérico',
      unit: ProductUnits.caja,
    ),

    // ====== CUIDADO PERSONAL (6 productos) ======
    Product(
      id: 'prod-064',
      code: '7501007201234',
      name: 'Shampoo Sedal 350ml',
      category: ProductCategories.cuidadoPersonal,
      price: 42.00,
      stock: 28,
      codeType: 'barcode',
      description: 'Shampoo para todo tipo de cabello',
      brand: 'Sedal',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-065',
      code: '7506306200123',
      name: 'Pasta Dental Colgate Triple Acción 75ml',
      category: ProductCategories.cuidadoPersonal,
      price: 32.00,
      stock: 45,
      codeType: 'barcode',
      description: 'Pasta dental',
      brand: 'Colgate',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-066',
      code: '7501001200456',
      name: 'Desodorante Axe Apollo 150ml',
      category: ProductCategories.cuidadoPersonal,
      price: 55.00,
      stock: 32,
      codeType: 'barcode',
      description: 'Desodorante en aerosol',
      brand: 'Axe',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-067',
      code: '7501007202345',
      name: 'Jabón de Tocador Palmolive 90g',
      category: ProductCategories.cuidadoPersonal,
      price: 12.00,
      stock: 65,
      codeType: 'barcode',
      description: 'Jabón de baño',
      brand: 'Palmolive',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-068',
      code: '7506306201234',
      name: 'Cepillo Dental Colgate Classic',
      category: ProductCategories.cuidadoPersonal,
      price: 22.00,
      stock: 38,
      codeType: 'barcode',
      description: 'Cepillo dental suave',
      brand: 'Colgate',
      unit: ProductUnits.pieza,
    ),
    Product(
      id: 'prod-069',
      code: '7501001201567',
      name: 'Desodorante Rexona para Mujer 50ml',
      category: ProductCategories.cuidadoPersonal,
      price: 48.00,
      stock: 25,
      codeType: 'barcode',
      description: 'Desodorante roll-on',
      brand: 'Rexona',
      unit: ProductUnits.pieza,
    ),
  ];

  /// Buscar producto por código (barras o QR)
  static Product? findProductByCode(String code) {
    try {
      return products.firstWhere((p) => p.code == code);
    } catch (e) {
      return null;
    }
  }

  /// Buscar productos por categoría
  static List<Product> getProductsByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }

  /// Obtener productos con stock bajo
  static List<Product> getLowStockProducts() {
    return products
        .where((p) => p.stock <= PosConfig.lowStockThreshold && p.stock > 0)
        .toList();
  }

  /// Obtener productos agotados
  static List<Product> getOutOfStockProducts() {
    return products.where((p) => p.stock == 0).toList();
  }

  /// Historial de ventas (35 ventas en los últimos 30 días)
  static final List<Sale> salesHistory = _generateSalesHistory();

  static List<Sale> _generateSalesHistory() {
    final List<Sale> sales = [];
    final List<String> cashiers = [
      'María González',
      'Carlos Rodríguez',
      'Ana Martínez',
      'Juan López'
    ];

    // Generar 35 ventas en los últimos 30 días
    for (int i = 0; i < 35; i++) {
      final daysAgo = (i * 30 / 35).floor();
      final saleDate = currentDate.subtract(Duration(days: daysAgo));

      // Variar la hora del día
      final hour = 9 + (i % 12);
      final minute = (i * 7) % 60;
      final dateWithTime = DateTime(
        saleDate.year,
        saleDate.month,
        saleDate.day,
        hour,
        minute,
      );

      // Generar 2-6 items por venta
      final itemCount = 2 + (i % 5);
      final List<SaleItem> items = [];

      for (int j = 0; j < itemCount; j++) {
        final productIndex = (i * 3 + j * 7) % products.length;
        final product = products[productIndex];
        final quantity = 1 + (j % 3);

        items.add(
          SaleItem(
            id: 'si-${i + 1}-${j + 1}',
            productId: product.id,
            product: product,
            quantity: quantity,
          ),
        );
      }

      final sale = Sale.fromItems(
        id: 'sale-${(i + 1).toString().padLeft(4, '0')}',
        items: items,
        cashier: cashiers[i % cashiers.length],
        taxRate: PosConfig.taxRate,
      );

      // Actualizar la fecha de la venta
      sales.add(sale.copyWith(date: dateWithTime));
    }

    // Ordenar por fecha descendente (más recientes primero)
    sales.sort((a, b) => b.date.compareTo(a.date));

    return sales;
  }

  /// Obtener ventas por rango de fechas
  static List<Sale> getSalesByDateRange(DateTime start, DateTime end) {
    return salesHistory
        .where((sale) =>
            sale.date.isAfter(start.subtract(const Duration(days: 1))) &&
            sale.date.isBefore(end.add(const Duration(days: 1))))
        .toList();
  }

  /// Obtener ventas del día actual
  static List<Sale> getTodaySales() {
    return salesHistory
        .where((sale) =>
            sale.date.year == currentDate.year &&
            sale.date.month == currentDate.month &&
            sale.date.day == currentDate.day)
        .toList();
  }

  /// Calcular total de ventas del día
  static double getTodayTotalSales() {
    return getTodaySales().fold(0.0, (sum, sale) => sum + sale.total);
  }

  /// Calcular promedio de ticket
  static double getAverageTicket() {
    if (salesHistory.isEmpty) return 0.0;
    final total =
        salesHistory.fold<double>(0.0, (sum, sale) => sum + sale.total);
    return total / salesHistory.length;
  }

  /// Obtener categoría más vendida
  static String getTopCategory() {
    final Map<String, int> categoryCount = {};

    for (final sale in salesHistory) {
      for (final item in sale.items) {
        final category = item.product.category;
        categoryCount[category] = (categoryCount[category] ?? 0) + item.quantity;
      }
    }

    if (categoryCount.isEmpty) return ProductCategories.bebidas;

    return categoryCount.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  /// Obtener productos más vendidos
  static List<Map<String, dynamic>> getTopProducts({int limit = 10}) {
    final Map<String, int> productSales = {};

    for (final sale in salesHistory) {
      for (final item in sale.items) {
        final productId = item.product.id;
        productSales[productId] =
            (productSales[productId] ?? 0) + item.quantity;
      }
    }

    final sortedProducts = productSales.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sortedProducts.take(limit).map((entry) {
      final product = products.firstWhere((p) => p.id == entry.key);
      return {
        'product': product,
        'quantity': entry.value,
      };
    }).toList();
  }
}
