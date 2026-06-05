import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/dio_config/AuthService.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionProvider extends ChangeNotifier {
  String? _token;
  bool _isSplashCompleted = false;
  String? get token => _token;

  bool get haySesionActiva {
    return _token!=null;
  }

  bool get isSplashCompleted => _isSplashCompleted;

  SessionProvider();

  Future<void> iniciarSesion(String user, String password) async {
    final respuesta = await Authservice().login(user, password);
    if (respuesta) {
      final pref = await SharedPreferences.getInstance();
      _token = pref.getString("jwt_token");
      notifyListeners();
    }
  }

  void splashCompleted() {
    _isSplashCompleted = true;
    notifyListeners();
  }

  Future<void> cerrarSesion() async {
    await Authservice().logout();
    notifyListeners();
  }

  Future<void> cargarSesion(BuildContext context) async {
    final pref = await SharedPreferences.getInstance();
    _token = pref.getString('jwt_token');
    if (_token != null && _token!.isNotEmpty) {
      if (context.mounted) {
        await context.read<ContactosProvider>().cargarContactos();
      }
    }
    splashCompleted();
    notifyListeners();
  }

  Future<bool> registrar(String usuario, String password) async{
    final resultado = await Authservice().registrar(usuario, password);
    return resultado;
  }
}
