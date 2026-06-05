class Contacto {
  int? _id;
  String _nombre;
  String _apellido;
  String _telefono;
  String _email;
  String? icon;

  Contacto({
    int? id,
    required nombre,
    required apellido,
    required telefono,
    required email,
  }) : _id = id,
       _nombre = nombre,
       _apellido = apellido,
       _telefono = telefono,
       _email = email;

  int? get idContacto => _id;
  // ignore: unnecessary_getters_setters
  String get nombreContacto => _nombre;
  // ignore: unnecessary_getters_setters
  String get apellidoContacto => _apellido;
  // ignore: unnecessary_getters_setters
  String get telefonoContacto => _telefono;
  // ignore: unnecessary_getters_setters
  String get emailContacto => _email;

  set idContacto(int id) => _id = id;
  set nombreContacto(String nombre) => _nombre = nombre;
  set apellidoContacto(String apellido) => _apellido = apellido;
  set telefonoContacto(String telefono) => _telefono = telefono;
  set emailContacto(String email) => _email = email;

  factory Contacto.fromJson(Map<String, dynamic> json) {
    return Contacto(
      id: json['id'] ?? json['Id'] ?? 0,
      nombre: json['nombre'] ?? json['Nombre'] ?? '',
      apellido: json['apellido'] ?? json['Apellido'] ?? '',
      telefono: json['telefono'] ?? json['Telefono'],
      email: json['email'] ?? json['Email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombre': _nombre,
      'apellido': _apellido,
      'telefono': _telefono,
      'email': _email,
    };
  }
}
