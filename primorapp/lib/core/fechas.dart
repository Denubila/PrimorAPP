/// Utilidades de fechas para PrimorAPP.
///
/// El taller opera en Colombia (America/Bogota), que usa UTC−5 fijo y no
/// tiene horario de verano desde 1993. Por eso el día local se calcula con un
/// desfase constante, sin depender de la zona horaria del dispositivo.
///
/// Regla del proyecto: no usar `DateTime.now()` disperso por la app; pedir la
/// hora a un [Reloj] (ver `relojProvider`) para poder probarla.
library;

import 'package:meta/meta.dart';

/// Desfase de America/Bogota respecto a UTC.
const Duration desfaseBogota = Duration(hours: -5);

/// Fuente de la hora actual. Inyectable para tests.
class Reloj {
  const Reloj();

  /// Instante actual.
  DateTime ahora() => DateTime.now();

  /// Día actual en Bogotá.
  Dia hoy() => Dia.de(ahora());
}

/// Reloj detenido en un instante fijo (útil en tests).
class RelojFijo extends Reloj {
  const RelojFijo(this.instante);

  final DateTime instante;

  @override
  DateTime ahora() => instante;
}

/// Convierte un instante a la "hora de pared" de Bogotá.
///
/// El resultado es un `DateTime` UTC cuyos campos (año, mes, día, hora…)
/// coinciden con los que vería una persona en Bogotá. Solo sirve para leer
/// campos o formatear, no para comparar instantes.
DateTime aHoraBogota(DateTime instante) => instante.toUtc().add(desfaseBogota);

/// Crea el instante correspondiente a una hora de pared en Bogotá.
DateTime instanteBogota(
  int anio,
  int mes,
  int dia, [
  int hora = 0,
  int minuto = 0,
]) => DateTime.utc(anio, mes, dia, hora, minuto).subtract(desfaseBogota);

/// Clave de día `YYYY-MM-DD` (campo `diaEntrega` / `dia`) de un instante.
String claveDia(DateTime instante) => Dia.de(instante).clave;

/// Clave de mes `YYYY-MM` (campo `mes` de movimientos) de un instante.
String claveMes(DateTime instante) {
  final b = aHoraBogota(instante);
  return '${_cuatro(b.year)}-${_dos(b.month)}';
}

/// `true` si [fechaEntrega] cae en un día anterior a hoy (en Bogotá).
///
/// No considera el estado del trabajo: eso lo decide el dominio de trabajos.
bool esDiaPasado(DateTime fechaEntrega, {required Dia hoy}) =>
    Dia.de(fechaEntrega).compareTo(hoy) < 0;

/// Un día calendario en Bogotá, sin hora.
///
/// Es la unidad para comparar fechas de entrega, contar aforo y agrupar
/// movimientos de caja.
@immutable
class Dia implements Comparable<Dia> {
  /// Crea un día normalizando desbordes (ej. 32 de enero → 1 de febrero).
  factory Dia(int anio, int mes, int dia) {
    final d = DateTime.utc(anio, mes, dia);
    return Dia._(d.year, d.month, d.day);
  }

  const Dia._(this.anio, this.mes, this.dia);

  /// Día en Bogotá al que pertenece [instante].
  factory Dia.de(DateTime instante) {
    final b = aHoraBogota(instante);
    return Dia._(b.year, b.month, b.day);
  }

  /// Interpreta una clave `YYYY-MM-DD`. Lanza [FormatException] si no es
  /// válida.
  factory Dia.desdeClave(String clave) {
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(clave);
    if (m == null) {
      throw FormatException('Clave de día inválida', clave);
    }
    final anio = int.parse(m.group(1)!);
    final mes = int.parse(m.group(2)!);
    final dia = int.parse(m.group(3)!);
    final resultado = Dia(anio, mes, dia);
    if (resultado.anio != anio ||
        resultado.mes != mes ||
        resultado.dia != dia) {
      throw FormatException('Fecha inexistente', clave);
    }
    return resultado;
  }

  final int anio;
  final int mes;
  final int dia;

  /// Clave `YYYY-MM-DD`.
  String get clave => '${_cuatro(anio)}-${_dos(mes)}-${_dos(dia)}';

  /// Clave de mes `YYYY-MM`.
  String get claveMes => '${_cuatro(anio)}-${_dos(mes)}';

  /// Día de la semana: 1 = lunes … 7 = domingo (igual que
  /// `configuracion.diasNoLaborables`).
  int get diaSemana => DateTime.utc(anio, mes, dia).weekday;

  /// Instante en que empieza este día en Bogotá (00:00 hora local).
  DateTime get inicio => instanteBogota(anio, mes, dia);

  /// Instante en que empieza el día siguiente (límite exclusivo del día).
  DateTime get fin => sumarDias(1).inicio;

  /// Fecha de pared para mostrar o usar con widgets de calendario
  /// (`DateTime` local a medianoche, sin significado de instante).
  DateTime get comoFechaLocal => DateTime(anio, mes, dia);

  Dia sumarDias(int dias) => Dia(anio, mes, dia + dias);

  Dia get siguiente => sumarDias(1);

  Dia get anterior => sumarDias(-1);

  /// Lunes de la semana de este día.
  Dia get inicioSemana => sumarDias(1 - diaSemana);

  /// Días desde este día hasta [otro] (negativo si [otro] es anterior).
  int diasHasta(Dia otro) => DateTime.utc(
    otro.anio,
    otro.mes,
    otro.dia,
  ).difference(DateTime.utc(anio, mes, dia)).inDays;

  bool esAntesDe(Dia otro) => compareTo(otro) < 0;

  bool esDespuesDe(Dia otro) => compareTo(otro) > 0;

  @override
  int compareTo(Dia otro) {
    if (anio != otro.anio) return anio.compareTo(otro.anio);
    if (mes != otro.mes) return mes.compareTo(otro.mes);
    return dia.compareTo(otro.dia);
  }

  @override
  bool operator ==(Object other) =>
      other is Dia &&
      other.anio == anio &&
      other.mes == mes &&
      other.dia == dia;

  @override
  int get hashCode => Object.hash(anio, mes, dia);

  @override
  String toString() => 'Dia($clave)';
}

String _dos(int n) => n.toString().padLeft(2, '0');

String _cuatro(int n) => n.toString().padLeft(4, '0');
