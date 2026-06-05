import 'package:dio/dio.dart';
import 'package:flutter_application_1/dio_config/JwtInterceptor.dart';

class ApiCliente {
   static final ApiCliente _instance = ApiCliente._internal();
  static const String _baseUrl = 'http://localhost:5281/api/'; 
  final Dio dio;
  factory ApiCliente() {
    return _instance;
  }
  ApiCliente._internal() : dio = Dio(
          BaseOptions(
            baseUrl: _baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ) {
    dio.interceptors.add(JwtIterceptor());
  }
}
