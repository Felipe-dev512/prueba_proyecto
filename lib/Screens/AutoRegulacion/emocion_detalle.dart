import 'package:flutter/material.dart';

class Emocion_Detalle extends StatelessWidget {
  final String emocion;

  const Emocion_Detalle({super.key, required this.emocion});

  String obtenerMensaje() {
    switch (emocion.toLowerCase()) {
      case "feliz":
        return "¡Qué alegría verte así! Disfruta este momento y compártelo con alguien.";
      case "triste":
        return "Está bien sentirse triste. Respira profundo… no estás solo.";
      case "enojado":
        return "El enojo es una emoción fuerte. Intenta apretar tus manos y soltarlas lentamente.";
      case "ansioso":
        return "Respira lento… cuenta 4 al inhalar y 4 al exhalar. Estás a salvo.";
      case "cansado":
        return "Tu cuerpo pide descanso. Estira tus brazos y toma un pequeño respiro.";
      case "confundido":
        return "Tómate tu tiempo. Mira a tu alrededor y enfócate en una cosa a la vez.";
      default:
        return "Respira profundo. Estás haciendo lo mejor que puedes.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: Text(emocion),
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(25),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            obtenerMensaje(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF384393),
            ),
          ),
        ),
      ),
    );
  }
}