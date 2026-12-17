import 'package:simpsons_app_project/models/personaje.dart';

class PersonajesResponse {
  final int count;
  final String? next;
  final String? prev;
  final int pages;
  final List<Personaje> results;

  PersonajesResponse({
    required this.count,
    this.next,
    this.prev,
    required this.pages,
    required this.results,
  });

  factory PersonajesResponse.fromJson(Map<String, dynamic> json) => PersonajesResponse(
        count: json["count"],
        next: json["next"],
        prev: json["prev"],
        pages: json["pages"],
        results: List<Personaje>.from(
          json["results"].map((x) => Personaje.fromJson(x)),
        ),
      );
}
