import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SessionProvider extends ChangeNotifier {
  String? _email;
  String? _password;
  bool _isSplashCompleted = false;
  String? get email => _email;
  String? get password => _password;

  bool get haySesionActiva {
  return _email != null && _password != null && 
         _email!.trim().isNotEmpty && 
         _password!.trim().isNotEmpty;
}
  bool get isSplashCompleted => _isSplashCompleted;

  SessionProvider();

  Future<void> iniciarSesion(String email, String password) async {
    final pref = await SharedPreferences.getInstance();
    pref.setString('email', email);
    pref.setString('password', password);
    _email = email;
    _password = password;
    notifyListeners();
  }

  void splashCompleted() {
    _isSplashCompleted = true;
    notifyListeners();
  }

  Future<void> cerrarSesion() async {
    _email = '';
    _password = '';
    (await SharedPreferences.getInstance()).remove('email');
    (await SharedPreferences.getInstance()).remove('password');
    notifyListeners();
  }

  Future<void> cargarSesion() async {
    final pref = await SharedPreferences.getInstance();
    _email = pref.getString('email') ?? '';
    _password = pref.getString('password') ?? '';
    splashCompleted();

    notifyListeners();
  }
}
