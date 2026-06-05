import 'package:dio/dio.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/dio_config/ApiCliente.dart';

class Contactoservice {
  final ApiCliente _apiCliente = ApiCliente();

  Future<List<Contacto>?> obtenerContactos() async {
    try {
      final response = await _apiCliente.dio.get('contacto');
      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> listaJson = response.data;
        return listaJson.map((json) => Contacto.fromJson(json)).toList();
      }
      return null;
    } on DioException catch (e) {
      print('Error al obtener contactos: ${e.response?.data ?? e.message}');
      return null;
    }
  }

  Future<bool> eliminarContacto(int id) async {
    try {
      final response = await _apiCliente.dio.delete('contacto/eliminar/$id');
      return response.statusCode == 200;
    } on DioException catch (e) {
      print('Error al eliminar contacto: ${e.response?.data ?? e.message}');
      return false;
    }
  }

  Future<Contacto?> crearContacto(Contacto nuevoContacto) async {
    try {
      final response = await _apiCliente.dio.post(
        'contacto/add', 
        data: nuevoContacto.toJson(),
      );
      if (response.statusCode == 201 || response.statusCode == 200) {
        print('Contacto creado exitosamente en la base de datos');
        return Contacto.fromJson(response.data);
      }
      return null;
    } on DioException catch (e) {
      print('Error al crear contacto: ${e.response?.data ?? e.message}');
      return null;
    }
  }

   Future<bool> editarContacto(Contacto contactoEditado) async {
    try {
      if (contactoEditado.idContacto == null) {
        print('Error: Intentaste editar un contacto sin ID');
        return false;
      }
      final response = await _apiCliente.dio.put(
        'contacto/editar/${contactoEditado.idContacto}', 
        data: contactoEditado.toJson(), 
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } on DioException catch (e) {
      print('Error al editar contacto: ${e.response?.data ?? e.message}');
      return false;
    }
  }

}