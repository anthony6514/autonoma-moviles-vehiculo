import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, "/login"),
              child: const Text("Login"),
            ), // ElevatedButton
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, "/registro"),
              child: const Text("Registro"),
            ), // FilledButton
          ],
        ),
      ), // Center
    ); // Scaffold
  }
}
