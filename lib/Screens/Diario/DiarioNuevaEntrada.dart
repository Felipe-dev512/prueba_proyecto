import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DiarioNuevaEntrada extends StatefulWidget {
  const DiarioNuevaEntrada({super.key});

  @override
  State<DiarioNuevaEntrada> createState() => _DiarioNuevaEntradaState();
}

class _DiarioNuevaEntradaState extends State<DiarioNuevaEntrada> {
  String emocion = "";
  final mejorDia = TextEditingController();
  final dificil = TextEditingController();
  final mensaje = TextEditingController();

  final List<String> emociones = ["😊", "😐", "😢", "😡", "🤯", "😴"];

  @override
  Widget build(BuildContext context) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Nueva Entrada"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "¿Cómo te sientes hoy?",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(height: 10),

          Wrap(
            spacing: 10,
            children: emociones.map((e) {
              return GestureDetector(
                onTap: () => setState(() => emocion = e),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: emocion == e ? Colors.amber : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(e, style: const TextStyle(fontSize: 28)),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          _campo("¿Qué fue lo mejor de tu día?", mejorDia),
          _campo("¿Qué fue lo más difícil hoy?", dificil),
          _campo("¿Quieres decirle algo a tu docente?", mensaje),

          const SizedBox(height: 25),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E3472),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection("diario")
                  .doc(uid)
                  .collection("entradas")
                  .add({
                "emocion": emocion,
                "mejorDia": mejorDia.text,
                "dificil": dificil.text,
                "mensaje": mensaje.text,
                "fecha": Timestamp.now(),
                "comentarioDocente": null,
              });

              Navigator.pop(context);
            },
            child: const Text("Guardar", style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }

  Widget _campo(String titulo, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: const TextStyle(color: Colors.white, fontSize: 16)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: 3,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}