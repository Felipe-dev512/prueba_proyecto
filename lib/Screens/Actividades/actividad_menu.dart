import 'package:flutter/material.dart';
import 'actividades_matematica.dart';
import 'actividades_lenguaje.dart';
import 'actividades_historia.dart';
import 'actividades_ciencias.dart';

class ActividadesMenu extends StatelessWidget {
  const ActividadesMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Actividades"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          children: [
            _cardItem(
              color: const Color.fromARGB(255, 65, 85, 235),
              titulo: "Matemática",
              icono: Icons.calculate,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ActividadesMatematica(),
                  ),
                );
              },
            ),

            _cardItem(
              color: const Color.fromARGB(255, 239, 98, 54),
              titulo: "Lenguaje",
              icono: Icons.menu_book,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ActividadesLenguaje(),
                  ),
                );
              },
            ),

            _cardItem(
              color: const Color.fromARGB(255, 240, 227, 79),
              titulo: "Historia",
              icono: Icons.history_edu,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ActividadesHistoria(),
                  ),
                );
              },
            ),

            _cardItem(
              color: const Color.fromARGB(255, 128, 233, 75),
              titulo: "Ciencias",
              icono: Icons.science,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ActividadesCiencias(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardItem({
    required Color color,
    required String titulo,
    required IconData icono,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icono, size: 50, color: Colors.black87),
              const SizedBox(height: 10),
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}