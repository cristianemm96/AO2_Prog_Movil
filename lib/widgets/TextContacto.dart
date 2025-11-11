import 'package:flutter/material.dart';

class TextoContacto extends StatelessWidget {
  final String texto;

  const TextoContacto(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(texto, style: const TextStyle(fontSize: 30));
  }
}
