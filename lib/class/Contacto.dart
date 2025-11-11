class Contacto {
  int? _id;
  String _nombre;
  String _apellido;
  String _telefono;
  String _direccion;
  String? icon;
  String _genero;

  Contacto({
    int? id,
    required nombre,
    required apellido,
    required telefono,
    required direccion,
    required genero,
  }) : _id = id,
       _nombre = nombre,
       _apellido = apellido,
       _telefono = telefono,
       _direccion = direccion,
       _genero = genero;

  int? get idContacto => _id;
  // ignore: unnecessary_getters_setters
  String get nombreContacto => _nombre;
  // ignore: unnecessary_getters_setters
  String get apellidoContacto => _apellido;
  // ignore: unnecessary_getters_setters
  String get telefonoContacto => _telefono;
  // ignore: unnecessary_getters_setters
  String get direccionContacto => _direccion;
  String get generoContacto => _genero;

  set idContacto(int id) => _id = id;
  set nombreContacto(String nombre) => _nombre = nombre;
  set apellidoContacto(String apellido) => _apellido = apellido;
  set telefonoContacto(String telefono) => _telefono = telefono;
  set direccionContacto(String direccion) => _direccion = direccion;
  set generoContacto(String genero) => _genero = genero;

  Map<String, dynamic> toMap() =>{
    "id": _id,
    "nombre" : _nombre,
    "apellido": _apellido,
    "telefono": _telefono,
    "direccion": _direccion,
    "icon": "2",
    "genero": _genero
  };
}
