// PersonalScreen es StatefulWidget porque usa TextEditingController para
// cada campo del formulario. Se crean en initState() y se liberan en dispose()
// para no gastar memoria.
// También necesita setState() para mostrar la fecha elegida en el showDatePicker.
import 'package:flutter/material.dart';
import 'package:devprofile_app/models/persona.dart';

class PersonalScreen extends StatefulWidget {
  // atributo para recibir la instancia de Persona, final porque el widget es inmutable
  final Persona persona;

  const PersonalScreen({super.key, required this.persona});

  @override
  State<PersonalScreen> createState() => _PersonalScreenState();
}

// estado, todo lo que cambia
class _PersonalScreenState extends State<PersonalScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Espinoza - Edit Profile')),
      body: Center(child: Text('Nombre: ${widget.persona.nombre}')),
    );
  }
}
