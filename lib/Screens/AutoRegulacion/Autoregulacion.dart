import 'package:flutter/material.dart';
import 'package:prueba_proyecto/Screens/AutoRegulacion/respiracion.dart';
import 'package:prueba_proyecto/Screens/AutoRegulacion/emociones.dart';
import 'package:prueba_proyecto/Screens/AutoRegulacion/zona_calma.dart';

class Autoregulacion extends StatelessWidget {
  const Autoregulacion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Autorregulación Emocional"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _cardItem(
              icon: Icons.air,
              text: "Respiración",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Respiracion()),
              ),
            ),
            _cardItem(
              icon: Icons.emoji_emotions,
              text: "Emociones",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Emociones()),
              ),
            ),
            _cardItem(
              icon: Icons.self_improvement,
              text: "Zona de calma",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ZonaCalma()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardItem({required IconData icon, required String text, required Function() onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: const Color(0xFF384393)),
            const SizedBox(height: 12),
            Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}