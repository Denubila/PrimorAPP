import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:primorapp/core/constantes.dart';

/// Sección principal de la navegación.
class _Destino {
  const _Destino(this.etiqueta, this.icono, this.iconoSeleccionado);

  final String etiqueta;
  final IconData icono;
  final IconData iconoSeleccionado;
}

/// Mismo orden que las ramas del router.
const List<_Destino> _destinos = [
  _Destino('Inicio', Icons.home_outlined, Icons.home),
  _Destino('Clientes', Icons.people_outline, Icons.people),
  _Destino('Trabajos', Icons.content_cut_outlined, Icons.content_cut),
  _Destino('Agenda', Icons.calendar_month_outlined, Icons.calendar_month),
  _Destino('Caja', Icons.point_of_sale_outlined, Icons.point_of_sale),
  _Destino('Más', Icons.menu, Icons.menu_open),
];

/// Estructura responsive: `NavigationBar` en móvil y `NavigationRail` en
/// pantallas de al menos [anchoEscritorio] px.
class ShellPrincipal extends StatelessWidget {
  const ShellPrincipal({required this.navegacion, super.key});

  final StatefulNavigationShell navegacion;

  void _ir(int indice) => navegacion.goBranch(
    indice,
    // Tocar la sección actual vuelve a su raíz.
    initialLocation: indice == navegacion.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final ancho = MediaQuery.sizeOf(context).width;
    if (ancho < anchoEscritorio) {
      return Scaffold(
        body: navegacion,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navegacion.currentIndex,
          onDestinationSelected: _ir,
          destinations: [
            for (final d in _destinos)
              NavigationDestination(
                icon: Icon(d.icono),
                selectedIcon: Icon(d.iconoSeleccionado),
                label: d.etiqueta,
              ),
          ],
        ),
      );
    }

    final extendido = ancho >= anchoRailExtendido;
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: extendido,
            labelType: extendido
                ? NavigationRailLabelType.none
                : NavigationRailLabelType.all,
            selectedIndex: navegacion.currentIndex,
            onDestinationSelected: _ir,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: extendido
                  ? Text(
                      nombreApp,
                      style: Theme.of(context).textTheme.titleLarge,
                    )
                  : const Icon(Icons.content_cut),
            ),
            destinations: [
              for (final d in _destinos)
                NavigationRailDestination(
                  icon: Icon(d.icono),
                  selectedIcon: Icon(d.iconoSeleccionado),
                  label: Text(d.etiqueta),
                ),
            ],
          ),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(child: navegacion),
        ],
      ),
    );
  }
}
