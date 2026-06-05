import 'package:flutter/material.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';
import 'package:flutter_application_1/widgets/ButtonStyle.dart';
import 'package:flutter_application_1/widgets/forms/InputFormField.dart';
import 'package:provider/provider.dart';

class EditionScreen extends StatefulWidget {
  const EditionScreen({super.key});

  @override
  State<StatefulWidget> createState() => _EditionScreenState();
}

class _EditionScreenState extends State<EditionScreen> {
  TextEditingController nombreController = TextEditingController();
  TextEditingController apellidoController = TextEditingController();
  TextEditingController telefonoController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  late Contacto contacto;
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      contacto = ModalRoute.of(context)!.settings.arguments as Contacto;
      nombreController.text = contacto.nombreContacto;
      apellidoController.text = contacto.apellidoContacto;
      telefonoController.text = contacto.telefonoContacto;
      emailController.text = contacto.emailContacto;
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    nombreController.dispose();
    apellidoController.dispose();
    telefonoController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Editar contacto'), leading: BackButton()),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InputFormField(controller: nombreController, labelText: 'Nombre'),
              InputFormField(
                controller: apellidoController,
                labelText: 'Apellido',
              ),
              InputFormField(
                controller: telefonoController,
                labelText: 'Telefono',
              ),
              InputFormField(
                controller: emailController,
                labelText: 'Email',
              ),
              
              ElevatedButton(
                onPressed: () {
                  contacto.nombreContacto = nombreController.text;
                  contacto.apellidoContacto = apellidoController.text;
                  contacto.telefonoContacto = telefonoController.text;
                  contacto.emailContacto = emailController.text;
                  context.read<ContactosProvider>().actualizarContacto(
                    contacto,
                  );
                  Navigator.pop(context, contacto);
                },
                style: estiloBotonPrimario(),
                child: Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
