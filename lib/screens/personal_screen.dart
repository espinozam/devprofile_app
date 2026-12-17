// PersonalScreen es StatefulWidget porque usa un controller (TextEditingController)
// para cada campo del formulario. Se crean en initState() y se liberan en
// dispose() para no gastar memoria.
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
  // clave para validar el formulario
  final _formKey = GlobalKey<FormState>();

  // un controller por cada campo del formulario
  late final TextEditingController _nombreController;
  late final TextEditingController _apellidoController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _fechaController;

  // fecha seleccionada con DateTime, el controller solo guarda el texto
  late DateTime _fechaNacimiento;

  @override
  void initState() {
    super.initState();
    // cargar en los campos los datos de la persona recibida
    _nombreController = TextEditingController(text: widget.persona.nombre);
    _apellidoController = TextEditingController(text: widget.persona.apellido);
    _emailController = TextEditingController(text: widget.persona.email);
    _passwordController = TextEditingController(text: widget.persona.password);
    _fechaNacimiento = widget.persona.fechaNacimiento;
    _fechaController = TextEditingController(
      text: _formatearFecha(_fechaNacimiento),
    );
  }

  @override
  void dispose() {
    // liberar memoria de los controllers al cerrar la pantalla
    _nombreController.dispose();
    _apellidoController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  // convierte un DateTime en texto dd/mm/aaaa
  String _formatearFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }

  // abre el calendario y guarda la fecha elegida
  Future<void> _seleccionarFecha() async {
    final fechaElegida = await showDatePicker(
      context: context,
      initialDate: _fechaNacimiento,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    // si se cancela el calendario o la pantalla ya no existe, no hacer nada
    if (fechaElegida == null || !mounted) return;
    setState(() {
      _fechaNacimiento = fechaElegida;
      _fechaController.text = _formatearFecha(fechaElegida);
    });
  }

  // validar si campo del formulario está vacío
  String? _validarObligatorio(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Campo obligatorio';
    }
    return null;
  }

  // valida, actualiza la persona y la devuelve a HomeScreen
  void _guardar() {
    // si algún campo obligatorio está vacío, no continuar
    // validate() comprueba todos los campos
    if (!_formKey.currentState!.validate()) return;

    // actualizar las propiedades del objeto Persona recibido
    final personaActualizada = widget.persona;
    personaActualizada.nombre = _nombreController.text;
    personaActualizada.apellido = _apellidoController.text;
    personaActualizada.email = _emailController.text;
    personaActualizada.password = _passwordController.text;
    personaActualizada.fechaNacimiento = _fechaNacimiento;

    // volver a HomeScreen enviando la persona actualizada
    Navigator.pop(context, personaActualizada);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Espinoza - Edit Profile')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // nombre: primera letra de cada palabra en mayúscula
            TextFormField(
              controller: _nombreController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'First Name'),
              validator: _validarObligatorio,
            ),
            const SizedBox(height: 12),

            // apellido
            TextFormField(
              controller: _apellidoController,
              decoration: const InputDecoration(labelText: 'Last Name'),
              validator: _validarObligatorio,
            ),
            const SizedBox(height: 12),

            // email: teclado con @
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: _validarObligatorio,
            ),
            const SizedBox(height: 12),

            // password
            TextFormField(
              controller: _passwordController,
              obscureText: true, // texto oculto
              decoration: const InputDecoration(labelText: 'Password'),
              validator: _validarObligatorio,
            ),
            const SizedBox(height: 12),

            // fecha de solo lectura: al tocarla abre el calendario
            TextFormField(
              controller: _fechaController,
              readOnly: true,
              onTap: _seleccionarFecha,
              decoration: const InputDecoration(labelText: 'Date of Birth'),
            ),
            const SizedBox(height: 24),

            // guardar y volver a HomeScreen
            FilledButton(
              onPressed: _guardar, // llamar la función para guardar
              child: const Text('Save and Return'),
            ),
          ],
        ),
      ),
    );
  }
}
