import 'package:flutter/material.dart';
import 'package:simpsons_app_project/models/personaje.dart';

class PersonajeDetalleScreen extends StatelessWidget {
  const PersonajeDetalleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Recogemos el personaje que nos mandó la pantalla anterior con "arguments"
    final personaje = ModalRoute.of(context)!.settings.arguments as Personaje;

    return Scaffold(
      appBar: AppBar(title: Text(personaje.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(
            personaje.imagenUrl,
            height: 200,
            errorBuilder: (_, __, ___) => const Icon(Icons.person, size: 100),
          ),
          const SizedBox(height: 16),

          // Información básica (si un dato falta, mostramos "Desconocida")
          Text('Edad: ${personaje.age ?? 'Desconocida'}'),
          Text('Género: ${personaje.gender}'),
          Text('Ocupación: ${personaje.occupation ?? 'Desconocida'}'),
          Text('Estado: ${personaje.status}'),

          const Divider(height: 32),
          const Text(
            'Frases',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          // Una fila por cada frase
          ...personaje.phrases.map(
            (frase) => ListTile(
              leading: const Icon(Icons.format_quote),
              title: Text(frase),
            ),
          ),
        ],
      ),
    );
  }
}
