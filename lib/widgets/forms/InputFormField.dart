import 'package:flutter/material.dart';

class InputFormField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final bool ocultar;
  const InputFormField({
    super.key,
    required this.controller,
    required this.labelText,
    this.ocultar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: controller,
          obscureText: ocultar,
          cursorColor: Colors.blueGrey,
          decoration: InputDecoration(
            labelText: labelText,
            border: OutlineInputBorder(),
            labelStyle: TextStyle(color: Colors.blue),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blue, width: 2),
            ),
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
