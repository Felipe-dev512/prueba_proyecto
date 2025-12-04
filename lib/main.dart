import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:prueba_proyecto/Screens/Diario/DiarioLista.dart';
import 'package:prueba_proyecto/Screens/Juego/Planta.dart';
import 'firebase_options.dart';

import 'Screens/Inicio/Pantalla1.dart';
import 'Screens/Inicio/Pantalla2.dart';
import 'Screens/Inicio/Pantalla3.dart';

import 'package:prueba_proyecto/Screens/AutoRegulacion/Autoregulacion.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/",
      routes: {
        "/": (context) => const Pantalla1(),
        "/pantalla2": (context) => const Pantalla2(),
        "/pantalla3": (context) => const Pantalla3(),

        "/autoRegulacion": (context) => const Autoregulacion(),
        "/diario": (context) => const DiarioLista(),
        "/planta": (context) => const PlantaCrece(),
      },
    );
  }
}