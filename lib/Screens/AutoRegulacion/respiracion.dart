import 'package:flutter/material.dart';

class Respiracion extends StatefulWidget {
  const Respiracion({super.key});

  @override
  State<Respiracion> createState() => _RespiracionState();
}

class _RespiracionState extends State<Respiracion> with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
      lowerBound: 0.8,
      upperBound: 1.2,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF384393),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E3472),
        title: const Text("Respiración Guiada"),
      ),
      body: Center(
        child: ScaleTransition(
          scale: controller,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              "Inhala...\nExhala...",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF384393),
              ),
            ),
          ),
        ),
      ),
    );
  }
}