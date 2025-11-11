import 'package:flutter/material.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';
import 'package:flutter_application_1/providers/SessionProvider.dart';
import 'package:flutter_application_1/routes/Routes.dart';
import 'package:flutter_application_1/widgets/Appbar.dart';
import 'package:flutter_application_1/widgets/ContactoTile.dart';
import 'package:provider/provider.dart';

class IndexScreen extends StatefulWidget {
  const IndexScreen({super.key});

  @override
  State<IndexScreen> createState() => _IndexScreenState();

  
}

class _IndexScreenState extends State<IndexScreen> {
  final TextEditingController _controller = TextEditingController();
  void _handleLogout(BuildContext appbarContext) async {
  //Eliminar la IndexScreen cuando se cierra la sesion
  Navigator.pop(appbarContext); 
  await Future.delayed(Duration(milliseconds: 10)); 
  Navigator.of(context).pushNamedAndRemoveUntil(
    Routes.loginRoute, 
    (Route<dynamic> route) => false,
  );
  
  await Future.delayed(Duration(milliseconds: 50)); 
  await context.read<SessionProvider>().cerrarSesion();
}

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<ContactosProvider>().cargarContactos();
      }
    });
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final contactosOriginales = context.watch<ContactosProvider>().contactos;
    final queryBusqueda = _controller.text.toLowerCase();
    final contactosFiltrados = contactosOriginales.where((c) {
      return c.nombreContacto.toLowerCase().contains(queryBusqueda) ||
          c.apellidoContacto.toLowerCase().contains(queryBusqueda);
    }).toList();

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(70),
        child: IndexAppBar(controller: _controller, onLogout: (ctx) => _handleLogout(ctx)),
      ),
      body: contactosFiltrados.isEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 60),
                SizedBox(height: 10),
                Center(child: Text('Sin contactos')),
              ],
            )
          : ListView.builder(
              itemCount: contactosFiltrados.length,
              itemBuilder: (context, index) {
                final contacto = contactosFiltrados[index];
                return ContactoTile(contacto: contacto);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, Routes.addContactRoute);
        },
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
    );
  }
}
