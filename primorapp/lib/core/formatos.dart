/// Formatos de presentación para PrimorAPP (locale es_CO).
///
/// - Dinero: enteros en pesos, sin decimales: `$ 45.000`.
/// - Fechas: siempre se muestran en hora de Bogotá.
///
/// Las funciones de fecha requieren haber llamado
/// `initializeDateFormatting(localeApp)` (se hace en `main`).
library;

import 'package:intl/intl.dart';
import 'package:primorapp/core/fechas.dart';

/// Locale de la aplicación.
const String localeApp = 'es_CO';

final NumberFormat _miles = NumberFormat.decimalPattern(localeApp);

/// Formatea un monto en pesos: `45000` → `$ 45.000`, `-1500` → `-$ 1.500`.
String formatearPesos(int monto) {
  final texto = '\$ ${_miles.format(monto.abs())}';
  return monto < 0 ? '-$texto' : texto;
}

/// Formatea un número con separador de miles sin símbolo: `45000` →
/// `45.000`. Útil para campos de entrada de montos.
String formatearMiles(int valor) => _miles.format(valor);

/// Interpreta un monto escrito por el usuario (`$ 45.000`, `45000`,
/// `45.000`). Ignora todo lo que no sea dígito; un `-` inicial lo hace
/// negativo. Devuelve `null` si no hay dígitos.
///
/// Como los montos son enteros en pesos, `.` y `,` se tratan como
/// separadores de miles.
int? parsearPesos(String texto) {
  final limpio = texto.trim();
  final digitos = limpio.replaceAll(RegExp(r'\D'), '');
  if (digitos.isEmpty) return null;
  final valor = int.tryParse(digitos);
  if (valor == null) return null;
  return limpio.startsWith('-') ? -valor : valor;
}

/// Formatea una medida en cm con coma decimal: `45.5` → `45,5`,
/// `40` → `40`.
String formatearMedida(num medida) {
  final redondeada = (medida * 10).round() / 10;
  if (redondeada == redondeada.roundToDouble()) {
    return redondeada.toInt().toString();
  }
  return redondeada.toStringAsFixed(1).replaceAll('.', ',');
}

/// Interpreta una medida escrita con coma o punto decimal. `null` si no es
/// un número positivo.
double? parsearMedida(String texto) {
  final valor = double.tryParse(texto.trim().replaceAll(',', '.'));
  if (valor == null || valor <= 0 || valor.isNaN || valor.isInfinite) {
    return null;
  }
  return valor;
}

/// Deja solo los dígitos de un teléfono.
String normalizarTelefono(String telefono) =>
    telefono.replaceAll(RegExp(r'\D'), '');

/// `true` si el teléfono tiene entre 7 y 13 dígitos (ver especificación).
bool telefonoValido(String telefono) {
  final n = normalizarTelefono(telefono).length;
  return n >= 7 && n <= 13;
}

/// Formatea un teléfono para mostrar: celular colombiano de 10 dígitos →
/// `300 123 4567`; fijo de 7 dígitos → `123 4567`; otros, solo dígitos.
String formatearTelefono(String telefono) {
  final d = normalizarTelefono(telefono);
  if (d.length == 10) {
    return '${d.substring(0, 3)} ${d.substring(3, 6)} ${d.substring(6)}';
  }
  if (d.length == 7) {
    return '${d.substring(0, 3)} ${d.substring(3)}';
  }
  return d;
}

const Map<String, String> _sinTildes = {
  'á': 'a',
  'à': 'a',
  'ä': 'a',
  'â': 'a',
  'é': 'e',
  'è': 'e',
  'ë': 'e',
  'ê': 'e',
  'í': 'i',
  'ì': 'i',
  'ï': 'i',
  'î': 'i',
  'ó': 'o',
  'ò': 'o',
  'ö': 'o',
  'ô': 'o',
  'ú': 'u',
  'ù': 'u',
  'ü': 'u',
  'û': 'u',
  'ñ': 'n',
};

/// Texto normalizado para búsquedas (`nombreBusqueda`): minúsculas, sin
/// tildes, sin espacios repetidos.
String normalizarBusqueda(String texto) {
  final minusculas = texto.toLowerCase().trim();
  final buffer = StringBuffer();
  for (final rune in minusculas.runes) {
    final c = String.fromCharCode(rune);
    buffer.write(_sinTildes[c] ?? c);
  }
  return buffer.toString().replaceAll(RegExp(r'\s+'), ' ');
}

/// `24/11/2026` (en hora de Bogotá).
String formatearFechaCorta(DateTime instante) =>
    DateFormat('dd/MM/yyyy', localeApp).format(aHoraBogota(instante));

/// `martes, 24 de noviembre de 2026` (en hora de Bogotá).
String formatearFechaLarga(DateTime instante) => DateFormat(
  "EEEE, d 'de' MMMM 'de' y",
  localeApp,
).format(aHoraBogota(instante));

/// `mar 24 nov` (en hora de Bogotá), para listas y calendario.
String formatearFechaCompacta(DateTime instante) => DateFormat(
  'EEE d MMM',
  localeApp,
).format(aHoraBogota(instante)).replaceAll('.', '');

/// `3:05 p. m.` (en hora de Bogotá).
String formatearHora(DateTime instante) =>
    DateFormat('h:mm a', localeApp).format(aHoraBogota(instante));

/// Nombre del día relativo a hoy: `Hoy`, `Mañana`, `Ayer` o la fecha
/// compacta.
String formatearDiaRelativo(Dia dia, {required Dia hoy}) {
  switch (hoy.diasHasta(dia)) {
    case 0:
      return 'Hoy';
    case 1:
      return 'Mañana';
    case -1:
      return 'Ayer';
    default:
      return formatearFechaCompacta(dia.inicio);
  }
}
