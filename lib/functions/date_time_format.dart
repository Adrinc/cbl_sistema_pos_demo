import 'package:intl/intl.dart';

/// Formatea fecha y hora completa en español: "3 de febrero del 2026 a las 13:30"
/// Para usar en tickets y reportes del sistema POS
String dateTimeFormat(DateTime? dateTime) {
  if (dateTime == null) return '-';
  
  // Formato fecha: día + de + mes + del + año
  final day = dateTime.day;
  final month = _getMonthName(dateTime.month);
  final year = dateTime.year;
  
  // Formato hora: HH:mm (24 horas)
  final hour = dateTime.hour.toString().padLeft(2, '0');
  final minute = dateTime.minute.toString().padLeft(2, '0');
  
  return '$day de $month del $year a las $hour:$minute';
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
