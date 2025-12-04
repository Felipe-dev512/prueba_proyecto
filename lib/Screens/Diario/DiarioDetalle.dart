import 'package:flutter/material.dart';

class DiarioDetalle extends StatelessWidget {
  final String id;
  final Map<String, dynamic> data;

  const DiarioDetalle({super.key, required this.id, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Entrada del Diario"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _item("Emoción:", data["emocion"] ?? "Sin datos"),
          _item("Lo mejor del día:", data["mejorDia"] ?? ""),
          _item("Lo más difícil:", data["dificil"] ?? ""),
          _item("Mensaje al docente:", data["mensaje"] ?? ""),

          const SizedBox(height: 20),
          const Divider(color: Colors.white70),

          _item("Comentario del docente:",
              data["comentarioDocente"] ?? "Aún no hay respuesta"),
        ],
      ),
    );
  }

  Widget _item(String titulo, String contenido) {
    return Card(
      color: Colors.white.withOpacity(0.9),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(contenido),
      ),
    );
  }
}