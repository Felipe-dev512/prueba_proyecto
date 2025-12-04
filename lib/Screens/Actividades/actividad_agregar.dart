import 'package:flutter/material.dart';

class ActividadAgregar extends StatefulWidget {
  const ActividadAgregar({super.key});

  @override
  State<ActividadAgregar> createState() => _ActividadAgregarState();
}

class _ActividadAgregarState extends State<ActividadAgregar> {
  final TextEditingController tituloCtrl = TextEditingController();
  final TextEditingController descripcionCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Añadir Módulo",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF384393),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: tituloCtrl,
              decoration: InputDecoration(
                labelText: "Título",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: descripcionCtrl,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: "Descripción",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  child: const Text(
                    "Cancelar",
                    style: TextStyle(color: Colors.red),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF384393),
                  ),
                  child: const Text("Guardar"),
                  onPressed: () {
                    if (tituloCtrl.text.isEmpty ||
                        descripcionCtrl.text.isEmpty) return;

                    Navigator.pop(
                      context,
                      {
                        "titulo": tituloCtrl.text,
                        "descripcion": descripcionCtrl.text,
                      },
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}