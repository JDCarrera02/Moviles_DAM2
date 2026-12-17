import 'package:flutter/material.dart';
import 'package:simpsons_app_project/models/personaje.dart';
import 'package:simpsons_app_project/services/personajes_service.dart';

class PersonajesProvider extends ChangeNotifier {
  final PersonajesService _service = PersonajesService();

  List<Personaje> _personajes = [];
  bool _cargando = false;
  String? _error;

  // Getters: las pantallas pueden LEER el estado, pero no cambiarlo
  List<Personaje> get personajes => _personajes;
  bool get cargando => _cargando;
  String? get error => _error;

  Future<void> cargarPersonajes() async {
    _cargando = true;
    _error = null; // limpiamos un posible error anterior
    notifyListeners();

    try {
      _personajes = await _service.obtenerPersonajes();
    } catch (e) {
      _error = e.toString();
    } finally {
      _cargando = false;
      notifyListeners();
    }
  }
}
