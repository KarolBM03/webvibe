import 'package:flutter/material.dart';
import 'animated_item.dart';
import 'project_detail_screen.dart';

class ProyectosScreen extends StatelessWidget {
  const ProyectosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> proyectos = [
      {
        'titulo': 'Gourmet Restaurant',
        'imagen': 'assets/proyectos/proyecto1.jpg',
        'descripcion':
            'A modern website for a restaurant, with a digital menu, online booking system, and animated dish gallery.'
      },
      {
        'titulo': 'Online Store',
        'imagen': 'assets/proyectos/proyecto2.jpg',
        'descripcion':
            'Complete e-commerce platform with shopping cart, payment gateway, and administration panel for products and sales.'
      },
      {
        'titulo': 'SaludPlus Clinic',
        'imagen': 'assets/proyectos/proyecto3.jpg',
        'descripcion':
            'Medical portal with patient registration, appointment system, email notifications, and responsive design.'
      },
      {
        'titulo': 'Fitness App',
        'imagen': 'assets/proyectos/proyecto4.jpg',
        'descripcion':
            'Mobile app with personalized routines, progress tracking and smartwatch connection.'
      },
      {
        'titulo': 'Travel Blog',
        'imagen': 'assets/proyectos/proyecto5.jpg',
        'descripcion':
            'Interactive blog with maps, photo gallery, comments and dark mode, optimized for SEO.'
      },
      {
        'titulo': 'Reservation System',
        'imagen': 'assets/proyectos/proyecto6.jpg',
        'descripcion':
            'Web platform for managing event bookings with an administrative panel and visual statistics.'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Our Projects",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF8E2DE2),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      GridView.builder(
                        physics:
                            const NeverScrollableScrollPhysics(), // 👈 evita scroll dentro del grid
                        shrinkWrap:
                            true, // 👈 hace que el grid se adapte al scroll exterior
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.75,
                        ),
                        itemCount: proyectos.length,
                        itemBuilder: (context, index) {
                          final proyecto = proyectos[index];
                          return AnimatedItem(
                            delay: index,
                            child: Card(
                              color: Colors.white.withOpacity(0.9),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 6,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(
                                          top: Radius.circular(16)),
                                      child: Image.asset(
                                        proyecto['imagen']!,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    child: Text(
                                      proyecto['titulo']!,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (_) => Dialog(
                                                backgroundColor:
                                                    Colors.transparent,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  child: Image.asset(
                                                    proyecto['imagen']!,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                Colors.purpleAccent,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 6),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: const Text(
                                            "See image",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    ProjectDetailScreen(
                                                  titulo: proyecto['titulo']!,
                                                  imagen: proyecto['imagen']!,
                                                  descripcion:
                                                      proyecto['descripcion']!,
                                                ),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.deepPurple,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 6),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: const Text(
                                            "Details",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
