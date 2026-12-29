import 'package:primorapp/core/fechas.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reloj_provider.g.dart';

/// Reloj de la app. Sobrescribir en tests con `RelojFijo`.
@Riverpod(keepAlive: true)
Reloj reloj(Ref ref) => const Reloj();
