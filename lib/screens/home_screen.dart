// homescreen es StatefulWidget porque guarda en _persona los datos nuevos del usuario que
// se muestran en ProfileCard y esta tarjeta se actualiza con estos nuevos datos.
// No puede ser StatelessWidget porque sus atributos son final y no se pueden modificar después de crearlo.

import 'package:flutter/material.dart';
import 'package:devprofile_app/routes/app_routes.dart';
import 'package:devprofile_app/models/persona.dart';
import 'package:devprofile_app/widgets/profile_card.dart';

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
      body: Padding(
        padding: const EdgeInsets.all(16), // margen de pantalla
        child: Column(
          crossAxisAlignment: CrossAxisAlignment
              .stretch, //los hijos ocupan el ancho del eje horizontal
          children: [
            // mostrar tarjeta
            ProfileCard(persona: _persona),

            // boton editar
            const SizedBox(height: 10),
            FilledButton(
              onPressed: () async {
                // enviar persona a PersonaScreen
                final resultado = await Navigator.pushNamed(
                  context,
                  AppRoutes.personal,
                  arguments: _persona,
                );
                if (!mounted) return; // si la pantalla no existe, salir
                // actualizar estado
                if (resultado is Persona) {
                  setState(() {
                    _persona = resultado;
                  });
                }
              },
              // actualizar estado
              child: const Text("Edit Profile"),
            ),

            // boton explorar widgets
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.widgets),
              child: const Text("Explore Widget Showcase"),
            ),
          ],
        ),
      ),
    );
  }
}
