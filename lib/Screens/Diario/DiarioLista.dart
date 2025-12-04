import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'DiarioNuevaEntrada.dart';
import 'DiarioDetalle.dart';

class DiarioLista extends StatelessWidget {
  const DiarioLista({super.key});

  @override
  Widget build(BuildContext context) {
    final String uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Mi Diario"),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2E3472),
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const DiarioNuevaEntrada()),
          );
        },
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("diario")
            .doc(uid)
            .collection("entradas")
            .orderBy("fecha", descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(
              child: Text(
                "Aún no tienes entradas en tu diario.",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data();
              return Card(
                color: Colors.white.withOpacity(0.9),
                child: ListTile(
                  title: Text(
                    data["emocion"] ?? "Sin emoción",
                    style: const TextStyle(fontSize: 22),
                  ),
                  subtitle: Text(
                    data["mejorDia"] ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: data["comentarioDocente"] != null
                      ? const Icon(Icons.mark_chat_read, color: Colors.green)
                      : const Icon(Icons.chat_bubble_outline, color: Colors.grey),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DiarioDetalle(
                          id: docs[index].id,
                          data: data,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}