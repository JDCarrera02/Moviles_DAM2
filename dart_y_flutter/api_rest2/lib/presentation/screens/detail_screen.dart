import 'package:api_rest2/model/personaje.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {

  final Personaje valPersonaje;
   
  const DetailScreen({super.key, required this.valPersonaje});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(valPersonaje.name),),
      body: Center(
         child: Text('Detalle de ${valPersonaje.name}'),
      ),
    );
  }
}