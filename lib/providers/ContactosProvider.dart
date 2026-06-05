import 'package:flutter/material.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/dio_config/ContactoService.dart';

class ContactosProvider extends ChangeNotifier {
  final List<Contacto> _contactos = [];

  List<Contacto> get contactos => List.unmodifiable(_contactos);

  Future<void> cargarContactos({String? request}) async {
    try {
      final allContactos = await Contactoservice().obtenerContactos();
      if(allContactos!=null){
        _contactos
        ..clear()
        ..addAll(allContactos);
      }
    } finally {
      notifyListeners();
    }
  }

  Future<void> agregarContacto(Contacto contacto) async {
    final resultado = await Contactoservice().crearContacto(contacto);
    if(resultado != null){
      cargarContactos();
      notifyListeners();
    }
  }

  Future<void> actualizarContacto(Contacto contacto) async {
    try {
      await Contactoservice().editarContacto(contacto);
      cargarContactos();
    } finally {}
  }

  Future<void> eliminarContacto(Contacto contacto) async {
    final id = contacto.idContacto;
    if (id == null) {
      return;
    }
    try {
      final eliminoContacto = await Contactoservice().eliminarContacto(id);
      if (eliminoContacto) {
        _contactos.removeWhere((c) => c.idContacto == id);
        notifyListeners();
      } 
    } catch (e) {
      print("Error al eliminar contacto de la DB: $e");
    }
  }
}
