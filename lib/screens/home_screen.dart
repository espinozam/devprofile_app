// homescreen es StatefulWidget porque guarda en _persona los datos nuevos del usuario que
// se muestran en ProfileCard y esta tarjeta se actualiza con estos nuevos datos.
// No puede ser StatelessWidget porque sus atributos son final y no se pueden modificar después de crearlo.

import 'package:flutter/material.dart';
import 'package:devprofile_app/models/persona.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // estado de la persona actual. Inicialmente valores por defecto
  Persona _persona = Persona.defecto();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DevProfile M3')),
      body: Center(child: Text('Home Screen')),
    );
  }
}