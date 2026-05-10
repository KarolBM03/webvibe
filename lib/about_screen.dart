import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: const Text("Who We Are"),
        backgroundColor: const Color(0xFF8E2DE2),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Encabezado con imagen y degradado
            Stack(
              children: [
                Container(
                  height: 250,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/inicio.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.5),
                        const Color(0xFF8E2DE2).withOpacity(0.6),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                const Positioned(
                  bottom: 30,
                  left: 20,
                  child: Text(
                    "Are WebVibe 💻",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                            color: Colors.black45,
                            offset: Offset(1, 2),
                            blurRadius: 4)
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Contenido principal
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "✨ Our Essence",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A00E0),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "At WebVibe we combine creativity and technology to create unique digital experiences."
                    "We specialize in the design and development of modern, functional, and visually appealing websites"
                    "that reflect the essence of each brand.",
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "🎯 Mission",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E2DE2),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Providing innovative digital solutions that drive our clients' growth,"
                    "bringing design, technology, and strategy to every project.",
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    "🚀 Vision",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E2DE2),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "To be a leading company in web development and digital branding, recognized for excellence,"
                    "innovation and the positive impact on our clients' online presence.",
                    style: TextStyle(fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    "💎 Values",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8E2DE2),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildValueItem(Icons.lightbulb_outline, "Creativity",
                      "Ideas that make your brand stand out."),
                  _buildValueItem(Icons.handshake_outlined, "Commitment",
                      "We are dedicated to your success."),
                  _buildValueItem(Icons.auto_graph_outlined, "Innovation",
                      "We use modern technology to make your brand stand out."),
                  _buildValueItem(Icons.favorite_outline, "Passion",
                      "We love what we do and it shows."),
                  const SizedBox(height: 50),
                  Center(
                    child: Text(
                      "💻 WebVibe • Your digital vibe on the web",
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Método auxiliar para mostrar los valores con icono
  Widget _buildValueItem(IconData icon, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF4A00E0)),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: "$title: ",
                style: const TextStyle(
                    color: Colors.black, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(
                    text: desc,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
