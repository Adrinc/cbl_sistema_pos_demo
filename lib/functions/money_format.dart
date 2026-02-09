/// Formatea cantidad monetaria en USD: "$ 15.00 USD"
/// Formato usado en todo el sistema POS
String moneyFormat(double amount) {
  // Formatear con 2 decimales y separador de miles
  final formatted = amount.toStringAsFixed(2);
  final parts = formatted.split('.');
  
  // Agregar comas como separador de miles
  final integerPart = parts[0];
  final decimalPart = parts.length > 1 ? parts[1] : '00';
  
  String result = '';
  int count = 0;
  
  for (int i = integerPart.length - 1; i >= 0; i--) {
    if (count > 0 && count % 3 == 0) {
      result = ',$result';
    }
    result = integerPart[i] + result;
    count++;
  }
  
  return '\$ $result.$decimalPart USD';
}

/// Formatea cantidad monetaria sin símbolo de moneda (solo número)
/// Útil para cálculos y displays internos
String moneyFormatSimple(double amount) {
  final formatted = amount.toStringAsFixed(2);
  final parts = formatted.split('.');
  
  final integerPart = parts[0];
  final decimalPart = parts.length > 1 ? parts[1] : '00';
  
  String result = '';
  int count = 0;
  
  for (int i = integerPart.length - 1; i >= 0; i--) {
    if (count > 0 && count % 3 == 0) {
      result = ',$result';
    }
    result = integerPart[i] + result;
    count++;
  }
  
  return '$result.$decimalPart';
}
