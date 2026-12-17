// WidgetScreen es StatefulWidget porque la lista de tecnologías cambia:
// al borrar un elemento con Dismissible hay que llamar a setState()
// para que la pantalla se vuelva a dibujar sin ese elemento.

import 'package:flutter/material.dart';

class WidgetScreen extends StatefulWidget {
  const WidgetScreen({super.key});

  @override
  State<WidgetScreen> createState() => _WidgetScreenState();
}

class _WidgetScreenState extends State<WidgetScreen> {
  // lista de tecnologías que se pueden borrar deslizando
  final List<String> _tecnologias = [
    'Flutter',
    'Dart',
    'Kotlin',
    'Java',
    'Firebase',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dismissible')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ExpansionTile: al tocarlo se despliega y muestra sus hijos
          const ExpansionTile(
            leading: Icon(Icons.info),
            title: Text('¿Cómo funciona?'),
            children: [
              ListTile(
                title: Text(
                  'Desliza una tecnología hacia un lado para borrarla.',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Dismissible: un elemento deslizable por cada tecnología
          for (final tecnologia in _tecnologias)
            Dismissible(
              key: ValueKey(tecnologia),
              background: Container(color: Colors.red),
              onDismissed: (_) {
                setState(() {
                  _tecnologias.remove(tecnologia);
                });
              },
              child: ListTile(title: Text(tecnologia)),
            ),
        ],
      ),
    );
  }
}
