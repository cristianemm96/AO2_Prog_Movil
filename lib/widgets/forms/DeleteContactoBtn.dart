import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/ButtonStyle.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/class/Contacto.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';

class DeleteContactoButton extends StatelessWidget {
  final Contacto contacto;

  const DeleteContactoButton({
    super.key,
    required this.contacto,
  });

  Future<void> _showConfirmationDialog(BuildContext context) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar Eliminación'),
        content: Text('¿Estás seguro de que deseas eliminar a ${contacto.nombreContacto}? Esto no se puede deshacer.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmar != true) return;
    await context.read<ContactosProvider>().eliminarContacto(contacto);
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => _showConfirmationDialog(context),
      style: estiloBotonPrimario(),
      child: const Text('Eliminar'),
    );
  }
}