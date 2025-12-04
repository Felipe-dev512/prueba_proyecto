import 'package:flutter/material.dart';
import 'package:prueba_proyecto/Screens/Actividades/actividad_menu.dart';
import 'package:prueba_proyecto/Screens/AutoRegulacion/Autoregulacion.dart';
import 'package:prueba_proyecto/Screens/Balance/balance_menu.dart';
import 'package:prueba_proyecto/Screens/Diario/DiarioLista.dart';
import 'package:prueba_proyecto/Screens/Historias/historias_menu.dart';
import 'package:prueba_proyecto/Screens/Juego/Planta.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Dashboard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
          _cardItem(
              icon: Icons.psychology,
              text: "Actividades",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ActividadesMenu(),
                  ),
                );
              },
            ),
            _cardItem(
              icon: Icons.favorite,
              text: "Auto Regulación",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Autoregulacion(),
                  ),
                );
              },
            ),
            _cardItem(
              icon: Icons.menu_book_rounded,
              text: "Cuentos",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistoriasMenu(),
                  ),
                );
              },
            ),
            _cardItem(
              icon: Icons.videogame_asset,
              text: "Juego",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlantaCrece(),
                  ),
                );
              },
            ),
            _cardItem(
              icon: Icons.book,
              text: "Diario",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DiarioLista(),
                  ),
                );
              },
            ),
            _cardItem(
              icon: Icons.balance,
              text: "Balance",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BalanceMenu(),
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
    required IconData icon,
    required String text,
    required Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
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
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}