import 'package:flutter/material.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> services = [
    {
      'icon': Icons.web,
      'title': 'Web page design and creation',
      'desc':
          'We develop modern, responsive, and customized websites for businesses, entrepreneurs, and personal projects.'
    },
    {
      'icon': Icons.brush,
      'title': 'Visual design and digital branding',
      'desc':
          'We create unique logos, color palettes, and visual styles for brands and social media.'
    },
    {
      'icon': Icons.devices,
      'title': 'Responsive Design',
      'desc':
          'Your website will look perfect on mobile phones, tablets, and computers with professional usability testing.'
    },
    {
      'icon': Icons.shopping_cart,
      'title': 'Basic online store',
      'desc':
          'We create online stores with simple catalogs and online payment integration.'
    },
    {
      'icon': Icons.trending_up,
      'title': 'Basic SEO and Optimization',
      'desc':
          'We improve your websites visibility with effective keywords, titles, and descriptions.'
    },
    {
      'icon': Icons.build,
      'title': 'Maintenance and updating',
      'desc':
          'We review and update the content, design, and performance according to your needs.'
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnimation = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Services',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF8E2DE2),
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
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: services.length,
            itemBuilder: (context, index) {
              final service = services[index];
              return AnimatedContainer(
                duration: Duration(milliseconds: 400 + (index * 150)),
                curve: Curves.easeOut,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Card(
                  color: Colors.white.withOpacity(0.9),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                  elevation: 8,
                  shadowColor: Colors.deepPurpleAccent.withOpacity(0.4),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          service['icon'],
                          color: const Color(0xFF8E2DE2),
                          size: 36,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                service['title'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Color(0xFF4A00E0),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                service['desc'],
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
