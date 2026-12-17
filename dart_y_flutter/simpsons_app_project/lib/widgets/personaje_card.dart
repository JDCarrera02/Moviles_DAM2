import 'package:flutter/material.dart';
import 'package:simpsons_app_project/models/personaje.dart';

class PersonajeCard extends StatelessWidget {
  final Personaje personaje;
  final VoidCallback onTap;

  const PersonajeCard({super.key, required this.personaje, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias, // recorta la imagen a las esquinas redondeadas
      child: InkWell(
        onTap: onTap, // hace la tarjeta pulsable
        child: Column(
          children: [
            // Expanded: la imagen ocupa SOLO el espacio que sobra -> no hay overflow
            Expanded(
              child: Image.network(
                personaje.imagenUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(Icons.person, size: 60),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                personaje.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis, // si el nombre es largo, pone "..."
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
