import 'package:flutter/material.dart';
import 'package:devprofile_app/models/persona.dart';

class PersonalScreen extends StatelessWidget {
  final Persona persona; // atributo para recibir la instancia de Persona, final porque es inmutable
  const PersonalScreen({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Espinoza - Edit Profile'),
      ),
      body: Center(
        child: const Text('Personal Screen'),
      )
    );
  }
}