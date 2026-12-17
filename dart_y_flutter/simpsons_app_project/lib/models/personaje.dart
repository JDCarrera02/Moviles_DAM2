import 'dart:convert';

Personaje personajeFromJson(String str) => Personaje.fromJson(json.decode(str));

String personajeToJson(Personaje data) => json.encode(data.toJson());

class Personaje {
  final int id;
  final int? age;
  final DateTime? birthdate;
  final String gender;
  final String name;
  final String? occupation;
  final String portraitPath;
  final List<String> phrases;
  final String status;

  Personaje({
    required this.id,
    this.age,
    this.birthdate,
    required this.gender,
    required this.name,
    this.occupation,
    required this.portraitPath,
    required this.phrases,
    required this.status,
  });

  // La API solo da la ruta ("/character/1.webp"); aquí montamos la URL completa
  String get imagenUrl => 'https://cdn.thesimpsonsapi.com/500$portraitPath';

  factory Personaje.fromJson(Map<String, dynamic> json) => Personaje(
        id: json["id"],
        age: json["age"],
        birthdate: json["birthdate"] == null ? null : DateTime.parse(json["birthdate"]),
        gender: json["gender"],
        name: json["name"],
        occupation: json["occupation"],
        portraitPath: json["portrait_path"],
        phrases: List<String>.from(json["phrases"].map((x) => x)),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "age": age,
        "birthdate": birthdate == null
            ? null
            : "${birthdate!.year.toString().padLeft(4, '0')}-${birthdate!.month.toString().padLeft(2, '0')}-${birthdate!.day.toString().padLeft(2, '0')}",
        "gender": gender,
        "name": name,
        "occupation": occupation,
        "portrait_path": portraitPath,
        "phrases": List<dynamic>.from(phrases.map((x) => x)),
        "status": status,
      };
}
