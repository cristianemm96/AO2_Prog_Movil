import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';
import 'package:flutter_application_1/providers/SessionProvider.dart';
import 'package:flutter_application_1/routes/Routes.dart';
import 'package:provider/provider.dart';

class InicioSesionBtn extends StatelessWidget {
  final TextEditingController ctrlEmail;
  final TextEditingController ctrlPassword;
  const InicioSesionBtn({
    super.key,
    required this.ctrlEmail,
    required this.ctrlPassword,
  });
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        final emailText = ctrlEmail.text.trim();
        final passwordText = ctrlPassword.text.trim();
        if (emailText.isEmpty && passwordText.isEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Credenciales inválidas')));
          return;
        }
        await context.read<SessionProvider>().iniciarSesion(
          emailText,
          passwordText,
        );
        if (!context.mounted) return;
        if (context.read<SessionProvider>().haySesionActiva) {
          await context.read<ContactosProvider>().cargarContactos();

          if (!context.mounted) return;
          Navigator.of(context).pushNamedAndRemoveUntil(
            Routes.indexRoute,
            (Route<dynamic> route) => false,
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Credenciales inválidas. Inténtalo de nuevo.'),
            ),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        fixedSize: Size(250, 40),
      ),
      child: Text('Iniciar sesión'),
    );
  }
}
