import 'package:intl/intl.dart';

/// Formatea fecha en español: "3 de febrero del 2026"
/// Para usar en el proyecto POS
String dateFormat(DateTime? date) {
  if (date == null) return '-';
  
  // Formato: día + de + mes + del + año
  final day = date.day;
  final month = _getMonthName(date.month);
  final year = date.year;
  
  return '$day de $month del $year';
}

/// Obtener nombre del mes en español
String _getMonthName(int month) {
  const months = [
    'enero',
    'febrero',
    'marzo',
    'abril',
    'mayo',
    'junio',
    'julio',
    'agosto',
    'septiembre',
    'octubre',
    'noviembre',
    'diciembre',
  ];
  
  return months[month - 1];
}
