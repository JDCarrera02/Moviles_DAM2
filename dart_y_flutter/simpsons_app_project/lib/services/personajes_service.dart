import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:simpsons_app_project/models/personaje.dart';
import 'package:simpsons_app_project/models/personajes_response.dart';

class PersonajesService {
  final String _baseUrl = 'thesimpsonsapi.com';

  // El servicio LANZA los errores; el Provider los captura
  Future<List<Personaje>> obtenerPersonajes() async {
    final response = await http.get(Uri.https(_baseUrl, '/api/characters'));

    if (response.statusCode != 200) {
      throw Exception('Ocurrió un error al traer los personajes');
    }

    final contenido = jsonDecode(response.body);
    final personajes = PersonajesResponse.fromJson(contenido);

    return personajes.results;
  }
}
