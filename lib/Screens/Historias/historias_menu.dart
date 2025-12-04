import 'package:flutter/material.dart';
import 'package:prueba_proyecto/Screens/Historias/historia_dragon.dart';

class HistoriasMenu extends StatelessWidget {
  const HistoriasMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Historias Interactivas"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _cardHistoria(
              titulo: "🐉 El pequeño dragón",
              descripcion: "Una historia sobre valentía y crecimiento personal.",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistoriaDragon(),
                  ),
                );
              },
            ),
          const SizedBox(height: 20),

          _cardHistoria(
            titulo: "✨ Próximamente",
            descripcion: "Más historias serán agregadas luego...",
            bloqueado: true,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _cardHistoria extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final bool bloqueado;
  final VoidCallback onTap;

  const _cardHistoria({
    required this.titulo,
    required this.descripcion,
    required this.onTap,
    this.bloqueado = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: bloqueado ? null : onTap,
      child: Opacity(
        opacity: bloqueado ? 0.5 : 1,
        child: Card(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Icono lateral
                Icon(
                  bloqueado ? Icons.lock : Icons.menu_book,
                  size: 40,
                  color: const Color(0xFF384393),
                ),

                const SizedBox(width: 20),

                // Título y descripción
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF384393),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        descripcion,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}