import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/SessionProvider.dart';
import 'package:flutter_application_1/routes/Routes.dart';
import 'package:flutter_application_1/widgets/forms/InputFormField.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController usuario = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       title: const Text('Registrar usuario'),
      ),

      body: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Crear cuenta",
              style: TextStyle(fontSize: 30, color: Colors.blueGrey),
            ),
            SizedBox(height: 40),
            InputFormField(controller: usuario, labelText: 'Email'),
            SizedBox(height: 10),
            InputFormField(
              controller: password,
              labelText: 'Password',
              ocultar: true,
            ),
            ElevatedButton(
              onPressed: () async {
                if (usuario.text.isEmpty || password.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Los campos no pueden estar vacíos"),
                    ),
                  );
                } else {
                  final resultado = await context
                      .read<SessionProvider>()
                      .registrar(usuario.text, password.text);
                  if (resultado) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Usuario creado con exito')),
                    );
                    Navigator.pushNamed(context, Routes.loginRoute);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ha ocurrio un error.')),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                fixedSize: Size(250, 40),
              ),
              child: Text("Enviar"),
            ),
          ],
        ),
      ),
    );
  }
}
