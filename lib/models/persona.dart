class Persona {
  // atributos
  String nombre;
  String apellido;
  String email;
  String password;
  DateTime fechaNacimiento;

  // constructor principal
  Persona({
    required this.nombre,
    required this.apellido,
    required this.email,
    required this.password,
    required this.fechaNacimiento,
  });

  // constructor nombrado con valores por defecto
  Persona.defecto()
    : nombre = 'Edwin',
      apellido = 'Espinoza Mercado',
      email = 'edwin@ejemplo.com',
      password = '123456',
      fechaNacimiento = DateTime(1995, 3, 27);
}
