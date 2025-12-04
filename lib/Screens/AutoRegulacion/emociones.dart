import 'package:flutter/material.dart';
import 'package:prueba_proyecto/Screens/AutoRegulacion/emocion_detalle.dart';

class Emociones extends StatelessWidget {
  const Emociones({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("¿Cómo te sientes?"),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        children: [
          _emojiItem(context, "😊", "Feliz"),
          _emojiItem(context, "😢", "Triste"),
          _emojiItem(context, "😡", "Enojado"),
          _emojiItem(context, "😰", "Ansioso"),
          _emojiItem(context, "😴", "Cansado"),
          _emojiItem(context, "😕", "Confundido"),
        ],
      ),
    );
  }

  Widget _emojiItem(BuildContext context, String emoji, String text) {
    return InkWell(
      onTap: () {
        // <-- aquí pasamos la emoción seleccionada al detalle:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Emocion_Detalle(emocion: text),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 60)),
              const SizedBox(height: 10),
              Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}