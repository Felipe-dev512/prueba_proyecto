import 'package:flutter/material.dart';

class BalanceResultado extends StatelessWidget {
  final double salud;
  final double trabajo;
  final double relaciones;
  final double emociones;
  final double energia;
  final double sueno;
  final double dinero;
  final double crecimiento;

  const BalanceResultado({
    super.key,
    required this.salud,
    required this.trabajo,
    required this.relaciones,
    required this.emociones,
    required this.energia,
    required this.sueno,
    required this.dinero,
    required this.crecimiento,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, double> areas = {
      "Salud física": salud,
      "Trabajo / Estudios": trabajo,
      "Relaciones": relaciones,
      "Emociones": emociones,
      "Energía diaria": energia,
      "Sueño": sueno,
      "Dinero": dinero,
      "Crecimiento personal": crecimiento,
    };

    // Ordenar de menor a mayor
    final peoresAreas = areas.entries.toList()
  ..sort((a, b) {
    final comp = a.value.compareTo(b.value);
    if (comp != 0) return comp;
    return a.key.compareTo(b.key); // desempate por orden alfabético
  });

    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Resultados"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Tu Balance Personal",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 20),

          ...areas.entries.map((e) => _item(e.key, e.value)),

          const SizedBox(height: 30),
          const Text(
            "Áreas que más necesitan atención",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),

          ...peoresAreas.take(3).map((e) => _recomendacion(e.key)),
        ],
      ),
    );
  }

  Widget _item(String titulo, double valor) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: Text(
          valor.toStringAsFixed(0),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _recomendacion(String area) {
    final Map<String, String> tips = {
      "Salud física": "Intenta caminar 10 minutos diarios y beber más agua.",
      "Trabajo / Estudios": "Divide tus tareas en pasos pequeños y manejables.",
      "Relaciones": "Busca una conversación honesta con alguien cercano.",
      "Emociones": "Tómate 5 minutos para respirar y procesar lo que sientes.",
      "Energía diaria": "Haz pequeñas pausas durante el día.",
      "Sueño": "Evita pantallas 30 minutos antes de acostarte.",
      "Dinero": "Anota tus gastos de esta semana.",
      "Crecimiento personal": "Aprende algo nuevo hoy, aunque sea pequeño.",
    };

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
        title: Text(area, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(tips[area] ?? ""),
      ),
    );
  }
}