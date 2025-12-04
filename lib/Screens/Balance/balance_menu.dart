import 'package:flutter/material.dart';
import 'balance_resultado.dart';

class BalanceMenu extends StatefulWidget {
  const BalanceMenu({super.key});

  @override
  State<BalanceMenu> createState() => _BalanceMenuState();
}

class _BalanceMenuState extends State<BalanceMenu> {
  // Valores iniciales
  double salud = 5;
  double trabajo = 5;
  double relaciones = 5;
  double emociones = 5;
  double energia = 5;
  double sueno = 5;
  double dinero = 5;
  double crecimiento = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Balance Personal"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          _slider("Salud física", salud, (v) => setState(() => salud = v)),
          _slider("Trabajo / Estudios", trabajo, (v) => setState(() => trabajo = v)),
          _slider("Relaciones", relaciones, (v) => setState(() => relaciones = v)),
          _slider("Emociones", emociones, (v) => setState(() => emociones = v)),
          _slider("Energía diaria", energia, (v) => setState(() => energia = v)),
          _slider("Sueño", sueno, (v) => setState(() => sueno = v)),
          _slider("Dinero", dinero, (v) => setState(() => dinero = v)),
          _slider("Crecimiento personal", crecimiento, (v) => setState(() => crecimiento = v)),

          const SizedBox(height: 30),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E3472),
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BalanceResultado(
                    salud: salud,
                    trabajo: trabajo,
                    relaciones: relaciones,
                    emociones: emociones,
                    energia: energia,
                    sueno: sueno,
                    dinero: dinero,
                    crecimiento: crecimiento,
                  ),
                ),
              );
            },
            child: const Text(
              "Ver resultados",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slider(String titulo, double valor, Function(double) onChanged) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Slider(
              value: valor,
              min: 1,
              max: 10,
              divisions: 9,
              label: valor.toStringAsFixed(0),
              activeColor: const Color(0xFF384393),
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}