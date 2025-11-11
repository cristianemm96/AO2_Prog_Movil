import 'package:flutter/material.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/routes/Routes.dart';

class ContactoTile extends StatelessWidget{
  final Contacto contacto;
  
  const ContactoTile({ super.key, required this.contacto});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(IconData(0xe491, fontFamily: 'MaterialIcons')),
      title: Text('${contacto.nombreContacto} ${contacto.apellidoContacto}'),
      subtitle: Text(contacto.telefonoContacto),
      onTap: () => Navigator.pushNamed(context, Routes.detailRoute, arguments: contacto),
    );
  }
  
}