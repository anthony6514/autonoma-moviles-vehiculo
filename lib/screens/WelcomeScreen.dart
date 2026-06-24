import 'package:flutter/material.dart';
import '../widgets/fondo_blur.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FondoBlur(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, "/login"),
                child: const Text("Login"),
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => Navigator.pushNamed(context, "/registro"),
                child: const Text("Registro"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
