import 'package:flutter/material.dart';
import 'package:simpsons_app_project/screens/screens.dart';

class AppRoutes {
  // Nombres de las rutas en un solo sitio
  static const String personajes = 'personajes';
  static const String detalle = 'detalle';

  // Qué pantalla abre cada ruta
  static Map<String, WidgetBuilder> routes = {
    personajes: (_) => const PersonajesScreen(),
    detalle: (_) => const PersonajeDetalleScreen(),
  };
}
