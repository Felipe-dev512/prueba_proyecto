import 'package:flutter/material.dart';

class PlantaCrece extends StatefulWidget {
  const PlantaCrece({super.key});

  @override
  State<PlantaCrece> createState() => _PlantaCreceState();
}

class _PlantaCreceState extends State<PlantaCrece> {
  double size = 120; // tamaño inicial de la planta

  void crecerPlanta() {
    setState(() {
      size += 15; // la planta crece un poquito
      if (size > 260) size = 260; // tamaño máximo
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Tu Plantita"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Toca la plantita para ayudarla a crecer 🌱",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 20),

            // ANIMACIÓN SUAVECITA
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              height: size,
              width: size,
              child: GestureDetector(
                onTap: crecerPlanta,
                child: Image.asset(
                  "assets/planta.png",
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF384393),
              ),
              onPressed: () {
                setState(() {
                  size = 120; // reiniciar planta
                });
              },
              child: const Text("Reiniciar 🌿"),
            ),
          ],
        ),
      ),
    );
  }
}