import 'dart:ui';
import 'package:flutter/material.dart';

class FondoBlur extends StatelessWidget {
  final Widget child;
  const FondoBlur({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // imagen de fondo
        Image.asset(
          'assets/fondo.jpg',
          fit: BoxFit.cover,
        ),
        // blur sobre la imagen
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Container(
            color: Colors.black.withOpacity(0.45),
          ),
        ),
        // contenido encima
        child,
      ],
    );
  }
}
