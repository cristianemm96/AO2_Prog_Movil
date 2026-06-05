import 'package:dio/dio.dart';
import 'package:flutter_application_1/dio_config/ApiCliente.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authservice {
  final ApiCliente _apiCliente = ApiCliente();

  Future<bool> registrar(String username, String password) async {
    try {
      final response = await _apiCliente.dio.post(
        'autenticacion/registrar',
        data: {'UserName': username, 'Password': password},
      );
      return response.statusCode == 200;
    } on DioException catch (e) {
      print('Error en registro: ${e.response?.data ?? e.message}');
      return false;
    }
  }

  Future<bool> login(String username, String password) async {
    try {
      final response = await _apiCliente.dio.post(
        'autenticacion/login',
        data: {'UserName': username, 'Password': password},
      );

      if (response.statusCode == 200 && response.data != null) {
        print( "token");
        final String? token = response.data['token'] ?? response.data['Token'];
        if (token != null) {
          SharedPreferences pref = await SharedPreferences.getInstance();
          await pref.setString("jwt_token", token);
          print('¡Token guardado con éxito!');
          return true;
        }
      }
      return false;
    } on DioException catch (e) {
      print('Error en login: ${e.response?.data ?? e.message}');
      return false;
    }
  }

  Future<String?> obtenerToken() async {
    SharedPreferences pref = await getSharedPreferences();
    return pref.getString("jwt_token");
  }

  Future<void> logout() async {
    SharedPreferences pref = await getSharedPreferences();
    await pref.remove("jwt_token");
  }

  Future<SharedPreferences> getSharedPreferences() async {
    final pref = await SharedPreferences.getInstance();
    return pref;
  }
}
