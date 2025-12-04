import 'package:flutter/material.dart';

class HistoriaDragon extends StatelessWidget {
  const HistoriaDragon({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Historia: El pequeño dragón"),
      ),
      body: PageView(
        children: const [
          _PaginaHistoria(
            imagen: "assets/huevo.png",
            titulo: "Un huevo especial",
            texto:
                "En un rincón tranquilo del valle descansaba un huevo morado con motas doradas.\n"
                "Una mañana comenzó a moverse… algo mágico estaba por nacer.",
          ),
          _PaginaHistoria(
            imagen: "assets/dragon_sentado.png",
            titulo: "El dragón recién nacido",
            texto:
                "El huevo se abrió y salió un pequeño dragón morado.\n"
                "Se sentó en la hierba moviendo su cola, feliz y sorprendido por su nuevo mundo.",
          ),
          _PaginaHistoria(
            imagen: "assets/dragon_triste.png",
            titulo: "Un pequeño problema",
            texto:
                "Intentó volar y lanzar fuego… pero no podía.\n"
                "Mientras los demás animales se movían con facilidad, él se sintió pequeño y triste.\n"
                "No sabía que todos los comienzos son difíciles.",
          ),
        ],
      ),
    );
  }
}

class _PaginaHistoria extends StatelessWidget {
  final String imagen;
  final String titulo;
  final String texto;

  const _PaginaHistoria({
    required this.imagen,
    required this.titulo,
    required this.texto,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Imagen
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(imagen, height: 250, fit: BoxFit.cover),
          ),

          const SizedBox(height: 20),

          // Título
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          // Texto de la historia
          Text(
            texto,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}