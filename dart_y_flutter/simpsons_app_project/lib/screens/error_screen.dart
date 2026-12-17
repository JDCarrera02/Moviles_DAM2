import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simpsons_app_project/providers/personajes_provider.dart';

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PersonajesProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 80, color: Colors.red),
              const SizedBox(height: 16),
              const Text(
                'No se pudieron cargar los personajes',
                style: TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(provider.error ?? '', textAlign: TextAlign.center),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                // read: solo llamamos a un método, no necesitamos redibujar
                onPressed: () => context.read<PersonajesProvider>().cargarPersonajes(),
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
