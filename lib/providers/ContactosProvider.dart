import 'package:flutter/material.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/database/contactoDBHelper.dart';

class ContactosProvider extends ChangeNotifier {
  ContactoDBHelper? _db;

  final List<Contacto> _contactos = [];

  List<Contacto> get contactos => List.unmodifiable(_contactos);

  Future<void> cargarContactos({String? request}) async {
    _db ??= ContactoDBHelper.instance;
    try {
      final allContactos = await _db!.getAllContactos();
      _contactos
        ..clear()
        ..addAll(allContactos);
    } finally {
      notifyListeners();
    }
  }

  Future<void> agregarContacto(Contacto contacto) async {
    final id = await _db!.addContacto(contacto);
    final ultimo = await _db!.getContactoById(id);
    _contactos.add(ultimo!);
    notifyListeners();
  }

  Future<void> actualizarContacto(Contacto contacto) async {
    try {
      await _db!.updateContacto(contacto);
      cargarContactos();
    } finally {}
  }

  Future<void> eliminarContacto(Contacto contacto) async {
    final id = contacto.idContacto;
    if (id == null) {
      print("#########ERROR: Contacto sin ID para borrar#########");
      return;
    }
    try {
      final filasAfectadas = await _db!.deleteContacto(id);
      if (filasAfectadas > 0) {
        _contactos.removeWhere((c) => c.idContacto == id);
        notifyListeners();
      } else {
        print(
          "ContactoDBHelper: No se encontró el contacto con ID $id en la DB.",
        );
      }
    } catch (e) {
      print("Error al eliminar contacto de la DB: $e");
    }
  }
}
