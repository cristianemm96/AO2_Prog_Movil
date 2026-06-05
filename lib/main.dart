import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screen/AddContactScreen.dart';
import 'package:flutter_application_1/presentation/screen/DetailScreen.dart';
import 'package:flutter_application_1/presentation/screen/EditionScreen.dart';
import 'package:flutter_application_1/presentation/screen/IndexScreen.dart';
import 'package:flutter_application_1/presentation/screen/RegisterScreen.dart';
import 'package:flutter_application_1/presentation/screen/SplashScreen.dart';
import 'package:flutter_application_1/presentation/screen/LoginScreen.dart';
import 'package:flutter_application_1/providers/ContactosProvider.dart';
import 'package:flutter_application_1/routes/Routes.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/providers/SessionProvider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => SessionProvider()),
        ChangeNotifierProvider(create: (context) => ContactosProvider()),
      ],
      child: Builder(builder: (context) => const MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SessionProvider>(
      builder: (context, sesion, _) {
        final Widget initialWidget;
        if (!sesion.isSplashCompleted) {
          initialWidget = const SplashScreen(key: ValueKey('splash'));
        } else if (sesion.haySesionActiva) {
          initialWidget = const IndexScreen();
        } else {
          initialWidget = const LoginScreen();
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Agenda",
          home: initialWidget,
          routes: {
            Routes.loginRoute: (context) =>
                const LoginScreen(key: ValueKey('login')),
            Routes.indexRoute: (context) =>
                context.read<SessionProvider>().haySesionActiva
                ? const IndexScreen(key: ValueKey('index'))
                : const LoginScreen(key: ValueKey('login')),
            Routes.registerUserRoute: (context) =>
                const RegisterScreen(key: ValueKey('register')),
            Routes.addContactRoute: (context) =>
                context.read<SessionProvider>().haySesionActiva
                ? const AddContactScreen(key: ValueKey('add'))
                : const LoginScreen(key: ValueKey('login')),
            Routes.detailRoute: (context) =>
                context.read<SessionProvider>().haySesionActiva
                ? const DetailScreen(key: ValueKey('detail'))
                : const LoginScreen(key: ValueKey('login')),
            Routes.editionContactRoute: (context) =>
                context.read<SessionProvider>().haySesionActiva
                ? const EditionScreen(key: ValueKey('edition'))
                : const LoginScreen(key: ValueKey('login')),
          },
        );
      },
    );
  }
}
