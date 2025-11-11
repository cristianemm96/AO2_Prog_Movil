import 'package:flutter/material.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';
import 'package:flutter_application_1/widgets/forms/InputFormField.dart';
import 'package:provider/provider.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<StatefulWidget> createState() => _AddContactScreen();
}

class _AddContactScreen extends State<AddContactScreen> {
  final TextEditingController nombre = TextEditingController();
  final TextEditingController apellido = TextEditingController();
  final TextEditingController telefono = TextEditingController();
  final TextEditingController domicilio = TextEditingController();
  String? _generoSeleccionado = "masculino";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: (AppBar(
        title: const Text('Agregar'),
        actions: [
          IconButton(
            onPressed: () {
              if(nombre.text.isNotEmpty && apellido.text.isNotEmpty && telefono.text.isNotEmpty){
                Provider.of<ContactosProvider>(
                context,
                listen: false,
              ).agregarContacto(
                newContacto(),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: const Text('Contacto agregado')),
              );
              Navigator.pop(context);
              }else{
                ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: const Text('Nombre, apellido, o telefono, no pueden estar vacíos.')),
              );
              }
              
            },
            icon: Icon(Icons.check),
          ),
        ],
      )),
      body: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InputFormField(controller: nombre, labelText: 'Nombre'),
            InputFormField(controller: apellido, labelText: 'Apellido'),
            InputFormField(controller: telefono, labelText: 'Telefono'),
            InputFormField(controller: domicilio, labelText: 'Direccion'),
            Column(
              children: [
                Text('Genero:'),
                RadioGroup<String>(
                  groupValue: _generoSeleccionado,
                  onChanged: (String? value) {
                    setState(() {
                      _generoSeleccionado = value;
                    });
                  },
                  child: Column(
                    children: [
                      RadioListTile(
                        value: 'masculino',
                        title: const Text('Masculino'),
                        activeColor: Colors.blue,
                      ),
                      RadioListTile(
                        value: 'femenino',
                        title: const Text('Femenino'),
                        activeColor: Colors.blue,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Contacto newContacto() {
    return Contacto(
                nombre: nombre.text,
                apellido: apellido.text,
                telefono: telefono.text,
                direccion: domicilio.text,
                genero: _generoSeleccionado,
              );
  }
}
