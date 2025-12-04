import 'package:flutter/material.dart';

class ZonaCalma extends StatelessWidget {
  const ZonaCalma({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Zona de Calma"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          CalmaCard(
            icono: "🌿",
            titulo: "Respiración profunda",
            descripcion: "Inhala por 4 segundos, mantén 2, y exhala por 4.",
          ),
          CalmaCard(
            icono: "🤲",
            titulo: "Manos a presión",
            descripcion: "Aprieta tus manos durante 5 segundos y relaja.",
          ),
          CalmaCard(
            icono: "🔊",
            titulo: "Sonidos relajantes",
            descripcion: "Imagina lluvia, viento suave o el mar.",
          ),
          CalmaCard(
            icono: "🧸",
            titulo: "Abraza algo suave",
            descripcion: "Un cojín o peluche puede ayudarte a calmarte.",
          ),
          CalmaCard(
            icono: "✨",
            titulo: "Cuenta 5 cosas",
            descripcion: "Identifica 5 cosas que puedas ver a tu alrededor.",
          ),
        ],
      ),
    );
  }
}

class CalmaCard extends StatelessWidget {
  final String icono;
  final String titulo;
  final String descripcion;

  const CalmaCard({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white.withOpacity(0.95),
      margin: const EdgeInsets.symmetric(vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Text(
              icono,
              style: const TextStyle(fontSize: 40),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E3472),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    descripcion,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}