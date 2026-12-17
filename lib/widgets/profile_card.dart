import 'package:flutter/material.dart';
import 'package:devprofile_app/models/persona.dart';

class ProfileCard extends StatelessWidget {
  // atributo de persona
  final Persona persona;

  const ProfileCard({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    final DateTime fecha = persona.fechaNacimiento;
    final String dia = fecha.day.toString().padLeft(2, '0');
    final String mes = fecha.month.toString().padLeft(2, '0');
    final String anio = fecha.year.toString();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          // alto mínimo: solo ocupa lo que miden los ListTile
          mainAxisSize: MainAxisSize.min,
          children: [
            // 3 ListTile para nombre, email y fecha
            ListTile(
              leading: const Icon(Icons.person),
              title: Text('Nombre completo: ${persona.nombre} ${persona.apellido}'),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: Text('Email: ${persona.email}'),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_month),
              title: Text('Fecha: $dia/$mes/$anio'),
            ),
          ],
        ),
      ),
    );
  }
}
