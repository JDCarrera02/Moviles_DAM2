import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpsons_app_project/providers/personajes_provider.dart';
import 'package:simpsons_app_project/routes/app_routes.dart';

void main() {
  runApp(
    // El Provider envuelve TODA la app: cualquier pantalla puede usarlo
    ChangeNotifierProvider(
      // Se crea el Provider y, nada más crearlo, empieza a cargar los personajes
      create: (_) => PersonajesProvider()..cargarPersonajes(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Los Simpson',
      theme: ThemeData(colorSchemeSeed: Colors.yellow, useMaterial3: true),
      initialRoute: AppRoutes.personajes,
      routes: AppRoutes.routes,
    );
  }
}
