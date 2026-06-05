import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JwtIterceptor extends Interceptor{
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? token = prefs.getString("jwt_token");
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    return super.onRequest(options, handler);
  }
}