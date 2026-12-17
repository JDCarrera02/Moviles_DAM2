import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpsons_app_project/providers/personajes_provider.dart';
import 'package:simpsons_app_project/routes/app_routes.dart';
import 'package:simpsons_app_project/screens/error_screen.dart';
import 'package:simpsons_app_project/widgets/personaje_card.dart';

class PersonajesScreen extends StatelessWidget {
  const PersonajesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: lee el Provider y redibuja esta pantalla con cada notifyListeners()
    final provider = context.watch<PersonajesProvider>();

    // Si hubo un error, mostramos la pantalla de error en lugar de esta
    if (provider.error != null) {
      return const ErrorScreen();
    }

    return Scaffold(
      appBar: AppBar(
        
        title: Text('Personajes'),
        backgroundColor: Colors.yellow,

      ),
      body: provider.cargando
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: provider.personajes.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 columnas
                childAspectRatio: 0.75, // más altas que anchas
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final personaje = provider.personajes[index];
                return PersonajeCard(
                  personaje: personaje,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.detalle,
                    arguments: personaje, // le pasamos el personaje al detalle
                  ),
                );
              },
            ),
    );
  }
}
