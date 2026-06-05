import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/SessionProvider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    cargarVariablesApp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text("Bienvenido a tu agenda"),
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
  
  void cargarVariablesApp() async{
    final dataLoading = context.read<SessionProvider>().cargarSesion(context);
    final minDuration = Future.delayed(const Duration(seconds: 2));

    await Future.wait([
      dataLoading,
      minDuration,
    ]);
  }
}
