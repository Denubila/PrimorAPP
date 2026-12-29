import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:primorapp/core/fechas.dart';
import 'package:primorapp/core/formatos.dart';

void main() {
  setUpAll(() => initializeDateFormatting(localeApp));

  group('pesos', () {
    test('formatearPesos usa punto de miles y sin decimales', () {
      expect(formatearPesos(45000), r'$ 45.000');
      expect(formatearPesos(0), r'$ 0');
      expect(formatearPesos(999), r'$ 999');
      expect(formatearPesos(1250000), r'$ 1.250.000');
      expect(formatearPesos(-1500), r'-$ 1.500');
    });

    test('formatearMiles', () {
      expect(formatearMiles(45000), '45.000');
    });

    test('parsearPesos acepta distintos formatos', () {
      expect(parsearPesos(r'$ 45.000'), 45000);
      expect(parsearPesos('45000'), 45000);
      expect(parsearPesos(' 1.250.000 '), 1250000);
      expect(parsearPesos('45,000'), 45000);
      expect(parsearPesos(r'-$ 1.500'), -1500);
      expect(parsearPesos(''), isNull);
      expect(parsearPesos('abc'), isNull);
    });

    test('formatear y parsear son inversas', () {
      for (final monto in [0, 1, 1000, 45000, 1250000, -800]) {
        expect(parsearPesos(formatearPesos(monto)), monto);
      }
    });
  });

  group('medidas', () {
    test('formatearMedida usa coma decimal y omite ,0', () {
      expect(formatearMedida(40), '40');
      expect(formatearMedida(40.0), '40');
      expect(formatearMedida(45.5), '45,5');
      expect(formatearMedida(45.25), '45,3');
    });

    test('parsearMedida acepta coma o punto y rechaza no positivos', () {
      expect(parsearMedida('45,5'), 45.5);
      expect(parsearMedida('45.5'), 45.5);
      expect(parsearMedida(' 40 '), 40);
      expect(parsearMedida('0'), isNull);
      expect(parsearMedida('-3'), isNull);
      expect(parsearMedida('x'), isNull);
    });
  });

  group('teléfonos', () {
    test('normalizarTelefono deja solo dígitos', () {
      expect(normalizarTelefono('+57 (300) 123-4567'), '573001234567');
    });

    test('telefonoValido: entre 7 y 13 dígitos', () {
      expect(telefonoValido('123456'), isFalse);
      expect(telefonoValido('1234567'), isTrue);
      expect(telefonoValido('300 123 4567'), isTrue);
      expect(telefonoValido('1234567890123'), isTrue);
      expect(telefonoValido('12345678901234'), isFalse);
    });

    test('formatearTelefono', () {
      expect(formatearTelefono('3001234567'), '300 123 4567');
      expect(formatearTelefono('6041234'), '604 1234');
      expect(formatearTelefono('+57 300 123 4567'), '573001234567');
    });
  });

  group('normalizarBusqueda', () {
    test('minúsculas, sin tildes y sin espacios repetidos', () {
      expect(normalizarBusqueda('  María  José Peña '), 'maria jose pena');
      expect(normalizarBusqueda('ÁNGELA Güiza'), 'angela guiza');
    });
  });

  group('fechas (hora de Bogotá)', () {
    // 25 nov 2026 02:30 UTC = martes 24 nov 2026, 9:30 p. m. en Bogotá.
    final instante = DateTime.utc(2026, 11, 25, 2, 30);

    test('formatearFechaCorta', () {
      expect(formatearFechaCorta(instante), '24/11/2026');
    });

    test('formatearFechaLarga', () {
      expect(
        formatearFechaLarga(instante),
        'martes, 24 de noviembre de 2026',
      );
    });

    test('formatearFechaCompacta no tiene puntos', () {
      final texto = formatearFechaCompacta(instante);
      expect(texto, contains('24'));
      expect(texto, isNot(contains('.')));
      expect(texto.toLowerCase(), startsWith('mar'));
    });

    test('formatearHora usa la hora de Bogotá', () {
      expect(formatearHora(instante), startsWith('9:30'));
    });

    test('formatearDiaRelativo', () {
      final hoy = Dia(2026, 11, 20);
      expect(formatearDiaRelativo(hoy, hoy: hoy), 'Hoy');
      expect(formatearDiaRelativo(hoy.siguiente, hoy: hoy), 'Mañana');
      expect(formatearDiaRelativo(hoy.anterior, hoy: hoy), 'Ayer');
      expect(
        formatearDiaRelativo(Dia(2026, 11, 24), hoy: hoy),
        formatearFechaCompacta(Dia(2026, 11, 24).inicio),
      );
    });
  });
}
