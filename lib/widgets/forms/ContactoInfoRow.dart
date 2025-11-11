import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/TextContacto.dart';

class ContactoInfoRow extends StatelessWidget {
  final IconData icono;
  final String texto;

  const ContactoInfoRow({
    required this.icono,
    required this.texto,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icono, size: 30, color: Colors.grey.shade700),
        SizedBox(width: 10),
        TextoContacto(texto),
      ],
    );
  }
}