import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primorapp/app/router.dart';
import 'package:primorapp/app/tema.dart';
import 'package:primorapp/core/constantes.dart';

/// Raíz de la aplicación.
class PrimorApp extends ConsumerWidget {
  const PrimorApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: nombreApp,
      debugShowCheckedModeBanner: false,
      theme: temaClaro(),
      themeMode: ThemeMode.light,
      locale: const Locale('es', 'CO'),
      supportedLocales: const [Locale('es', 'CO'), Locale('es')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
