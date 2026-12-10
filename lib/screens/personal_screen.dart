import 'package:devprofile_app/models/persona.dart';
import 'package:flutter/material.dart';

class PersonalScreen extends StatelessWidget {
  // atributo para recibir la instancia de Persona, final porque el widget es inmutable
  final Persona persona;

  const PersonalScreen({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Espinoza - Edit Profile')),
      body: Center(child: Text('Nombre: ${persona.nombre}')),
    );
  }
}
