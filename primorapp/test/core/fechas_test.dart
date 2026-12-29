import 'package:flutter_test/flutter_test.dart';
import 'package:primorapp/core/fechas.dart';

void main() {
  group('Dia.de (día local de Bogotá)', () {
    test('las 11 p. m. de Bogotá siguen siendo el mismo día', () {
      // 24 nov 23:00 Bogotá = 25 nov 04:00 UTC.
      final instante = DateTime.utc(2026, 11, 25, 4);
      expect(Dia.de(instante), Dia(2026, 11, 24));
    });

    test('la medianoche de Bogotá ya es el día siguiente', () {
      final instante = DateTime.utc(2026, 11, 25, 5);
      expect(Dia.de(instante), Dia(2026, 11, 25));
    });

    test('no depende de la zona del instante recibido', () {
      final utc = DateTime.utc(2026, 1, 1, 3);
      expect(Dia.de(utc.toLocal()), Dia.de(utc));
      expect(Dia.de(utc), Dia(2025, 12, 31));
    });
  });

  group('claves', () {
    test('claveDia y claveMes usan hora de Bogotá', () {
      final instante = DateTime.utc(2026, 3, 1, 2); // 28 feb 21:00 Bogotá.
      expect(claveDia(instante), '2026-02-28');
      expect(claveMes(instante), '2026-02');
    });

    test('Dia.clave rellena con ceros', () {
      expect(Dia(2026, 1, 5).clave, '2026-01-05');
      expect(Dia(2026, 1, 5).claveMes, '2026-01');
    });

    test('desdeClave es inversa de clave', () {
      final dia = Dia(2026, 12, 31);
      expect(Dia.desdeClave(dia.clave), dia);
    });

    test('desdeClave rechaza claves inválidas o inexistentes', () {
      expect(() => Dia.desdeClave('2026-2-1'), throwsFormatException);
      expect(() => Dia.desdeClave('2026-02-30'), throwsFormatException);
      expect(() => Dia.desdeClave('hoy'), throwsFormatException);
    });
  });

  group('aritmética de días', () {
    test('normaliza desbordes de mes y año', () {
      expect(Dia(2026, 1, 32), Dia(2026, 2, 1));
      expect(Dia(2026, 12, 31).siguiente, Dia(2027, 1, 1));
      expect(Dia(2026, 3, 1).anterior, Dia(2026, 2, 28));
      expect(Dia(2028, 3, 1).anterior, Dia(2028, 2, 29)); // bisiesto
    });

    test('diasHasta', () {
      expect(Dia(2026, 11, 20).diasHasta(Dia(2026, 11, 24)), 4);
      expect(Dia(2026, 11, 24).diasHasta(Dia(2026, 11, 20)), -4);
      expect(Dia(2026, 12, 30).diasHasta(Dia(2027, 1, 2)), 3);
    });

    test('diaSemana: 1 = lunes … 7 = domingo', () {
      expect(Dia(2026, 11, 23).diaSemana, 1); // lunes
      expect(Dia(2026, 11, 29).diaSemana, 7); // domingo
    });

    test('inicioSemana devuelve el lunes', () {
      expect(Dia(2026, 11, 26).inicioSemana, Dia(2026, 11, 23));
      expect(Dia(2026, 11, 29).inicioSemana, Dia(2026, 11, 23));
      expect(Dia(2026, 11, 23).inicioSemana, Dia(2026, 11, 23));
    });

    test('orden y comparaciones', () {
      final a = Dia(2026, 11, 20);
      final b = Dia(2026, 11, 21);
      expect(a.esAntesDe(b), isTrue);
      expect(b.esDespuesDe(a), isTrue);
      expect([b, a]..sort(), [a, b]);
      expect(a == Dia(2026, 11, 20), isTrue);
      expect({a, Dia(2026, 11, 20)}, hasLength(1));
    });
  });

  group('límites del día', () {
    test('inicio es la medianoche de Bogotá en UTC', () {
      expect(Dia(2026, 11, 24).inicio, DateTime.utc(2026, 11, 24, 5));
      expect(Dia(2026, 11, 24).fin, DateTime.utc(2026, 11, 25, 5));
    });

    test('instanteBogota y aHoraBogota son inversas', () {
      final instante = instanteBogota(2026, 11, 24, 15, 30);
      expect(instante, DateTime.utc(2026, 11, 24, 20, 30));
      final pared = aHoraBogota(instante);
      expect(
        [pared.year, pared.month, pared.day, pared.hour, pared.minute],
        [2026, 11, 24, 15, 30],
      );
    });

    test('comoFechaLocal conserva año, mes y día', () {
      final f = Dia(2026, 11, 24).comoFechaLocal;
      expect([f.year, f.month, f.day], [2026, 11, 24]);
    });
  });

  group('esDiaPasado', () {
    final hoy = Dia(2026, 11, 20);

    test('ayer es pasado; hoy y mañana no', () {
      expect(
        esDiaPasado(instanteBogota(2026, 11, 19, 23, 59), hoy: hoy),
        isTrue,
      );
      expect(esDiaPasado(instanteBogota(2026, 11, 20), hoy: hoy), isFalse);
      expect(esDiaPasado(instanteBogota(2026, 11, 21), hoy: hoy), isFalse);
    });
  });

  group('Reloj', () {
    test('RelojFijo devuelve siempre el mismo instante y día', () {
      final reloj = RelojFijo(DateTime.utc(2026, 11, 21, 2)); // 20 nov 21:00.
      expect(reloj.ahora(), DateTime.utc(2026, 11, 21, 2));
      expect(reloj.hoy(), Dia(2026, 11, 20));
    });
  });
}
