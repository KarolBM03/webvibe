import 'package:flutter/material.dart';

/// 📦 Componente reutilizable para animar widgets.
/// Lo usamos para que las secciones aparezcan con una transición suave.
class AnimatedItem extends StatelessWidget {
  final Widget child;
  final int delay;

  const AnimatedItem({
    Key? key,
    required this.child,
    this.delay = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final tween = Tween(begin: const Offset(0, 0.1), end: Offset.zero);
    return TweenAnimationBuilder(
      tween: tween,
      duration: Duration(milliseconds: 700 + delay),
      curve: Curves.easeOut,
      builder: (context, Offset offset, child) {
        return Transform.translate(
          offset: Offset(0, 50 * offset.dy),
          child: Opacity(
            opacity: 1 - offset.dy,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
