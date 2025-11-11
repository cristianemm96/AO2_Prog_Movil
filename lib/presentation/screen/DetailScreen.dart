import 'package:flutter/material.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/routes/Routes.dart';
import 'package:flutter_application_1/widgets/ButtonStyle.dart';
import 'package:flutter_application_1/widgets/TextContacto.dart';
import 'package:flutter_application_1/widgets/forms/ContactoInfoRow.dart';
import 'package:flutter_application_1/widgets/forms/DeleteContactoBtn.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final contacto = ModalRoute.of(context)!.settings.arguments as Contacto;
    return Scaffold(
      appBar: AppBar(leading: BackButton(), title: Text('Detalle de contacto')),
      body: Container(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 50),
            SizedBox(height: 10),
            TextoContacto(
              "${contacto.nombreContacto} ${contacto.apellidoContacto}",
            ),
            Divider(),
            SizedBox(height: 10),
            ContactoInfoRow(
              icono: (Icons.phone),
              texto: contacto.telefonoContacto,
            ),
            SizedBox(height: 10),
            Divider(),
            ContactoInfoRow(
              icono: (Icons.home),
              texto: contacto.direccionContacto,
            ),
            SizedBox(height: 10),
            Divider(),
            ContactoInfoRow(
              icono: (Icons.person_3_rounded),
              texto: contacto.generoContacto,
            ),
            SizedBox(height: 20),
            Divider(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  Routes.editionContactRoute,
                  arguments: contacto,
                );
              },
              style: estiloBotonPrimario(),
              child: Text('Editar'),
            ),
            SizedBox(height: 10),
            DeleteContactoButton(contacto: contacto),
          ],
        ),
      ),
    );
  }
}
