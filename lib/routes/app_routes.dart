import 'package:flutter/material.dart';
import 'package:devprofile_app/models/persona.dart';
import 'package:devprofile_app/screens/home_screen.dart';
import 'package:devprofile_app/screens/personal_screen.dart';
import 'package:devprofile_app/screens/widget_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String personal = '/personal';
  static const String widgets = '/widgets';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        // pantalla de inicio
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case personal:
        // obtener argumentos de la ruta
        final args = settings.arguments;

        // comprobar si los argumentos son de tipo Persona
        if (args is Persona) {
          // pasar la instancia de Persona al constructor de PersonalScreen
          return MaterialPageRoute(
            builder: (_) => PersonalScreen(persona: args),
          );
        }
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case widgets:
        // pantalla de widgets
        return MaterialPageRoute(builder: (_) => const WidgetScreen());
      default:
        // ir a pantalla de inicio si no coincide ninguna ruta
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
