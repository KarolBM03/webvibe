import 'package:flutter/material.dart';
import 'animated_item.dart';

class ProjectDetailScreen extends StatelessWidget {
  final String titulo;
  final String imagen;
  final String descripcion;

  const ProjectDetailScreen({
    super.key,
    required this.titulo,
    required this.imagen,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: const Color(0xFF8E2DE2),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AnimatedItem(
              delay: 1,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                child: Image.asset(imagen, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),
            AnimatedItem(
              delay: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  descripcion,
                  style: const TextStyle(fontSize: 16, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            const SizedBox(height: 30),
            AnimatedItem(
              delay: 3,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8E2DE2),
                  foregroundColor: Colors.white, //
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                icon: const Icon(Icons.arrow_back),
                label: const Text("Return"),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
