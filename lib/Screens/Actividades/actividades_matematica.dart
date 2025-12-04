import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ActividadesMatematica extends StatelessWidget {
  const ActividadesMatematica({super.key});

  void _agregarModulo(BuildContext context) {
    final tituloCtrl = TextEditingController();
    final descripcionCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nuevo Módulo de Matemáticas"),
          content: SizedBox(
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloCtrl,
                  decoration: const InputDecoration(labelText: "Título"),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: descripcionCtrl,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: "Descripción"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancelar")),
            ElevatedButton(
              onPressed: () async {
                if (tituloCtrl.text.isEmpty || descripcionCtrl.text.isEmpty) {
                  return;
                }

                await FirebaseFirestore.instance
                    .collection("modulos_matematicas")
                    .add({
                  "titulo": tituloCtrl.text,
                  "descripcion": descripcionCtrl.text,
                  "fecha": DateTime.now(),
                });

                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }

  void _eliminarModulo(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Eliminar módulo"),
          content:
              const Text("¿Seguro que deseas eliminar este módulo? Esta acción no se puede deshacer."),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancelar")),
            ElevatedButton(
              onPressed: () async {
                await FirebaseFirestore.instance
                    .collection("modulos_matematicas")
                    .doc(id)
                    .delete();

                Navigator.pop(context);
              },
              child: const Text("Eliminar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Matemáticas"),
        backgroundColor: Colors.blue[700],
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("modulos_matematicas")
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
                "No hay módulos en este momento",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final m = docs[i];
              return Card(
                child: ListTile(
                  title: Text(m["titulo"]),
                  subtitle: Text(m["descripcion"]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _eliminarModulo(context, m.id),
                  ),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue[700],
        child: const Icon(Icons.add),
        onPressed: () => _agregarModulo(context),
      ),
    );
  }
}