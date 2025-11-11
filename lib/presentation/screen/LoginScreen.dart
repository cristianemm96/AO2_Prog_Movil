import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/forms/InicioSesionBtn.dart';
import 'package:flutter_application_1/widgets/forms/InputFormField.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 80, color: Colors.blueGrey,),
            Text("Mi agenda", style: TextStyle(fontSize: 30, color: Colors.blueGrey)),
            SizedBox(height: 40),
            InputFormField(controller: email, labelText: 'Email'),
            InputFormField(
              controller: password,
              labelText: 'Contraseña',
              ocultar: true,
            ),
            SizedBox(height: 20),
            InicioSesionBtn(ctrlEmail: email, ctrlPassword: password),
          ],
        ),
      ),
    );
  }
}
