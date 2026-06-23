import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasena = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  void dispose() {
    correo.dispose();
    contrasena.dispose();
    super.dispose();
  }

  void _mostrarDialog(String titulo, String mensaje, {bool exito = false}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(titulo),
        content: Text(mensaje),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              if (exito) {
                Navigator.pushNamed(context, "/guardar");
              }
            },
            child: const Text("Aceptar"),
          ),
        ],
      ),
    );
  }

  Future<void> _login() async {
    if (correo.text.isEmpty || contrasena.text.isEmpty) {
      _mostrarDialog("Campos requeridos", "Ingresa correo y contraseña.");
      return;
    }

    try {
      // Login con Firebase Auth — actualiza "Fecha de acceso" en consola
      await _auth.signInWithEmailAndPassword(
        email: correo.text.trim(),
        password: contrasena.text.trim(),
      );

      correo.clear();
      contrasena.clear();

      if (!mounted) return;
      _mostrarDialog(
        "Bienvenido",
        "Inicio de sesión exitoso.",
        exito: true,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      String mensaje;
      if (e.code == 'user-not-found' || e.code == 'invalid-credential') {
        mensaje = "Correo o contraseña incorrectos.";
      } else if (e.code == 'wrong-password') {
        mensaje = "Contraseña incorrecta.";
      } else if (e.code == 'invalid-email') {
        mensaje = "El formato del correo no es válido.";
      } else if (e.code == 'user-disabled') {
        mensaje = "Esta cuenta ha sido deshabilitada.";
      } else {
        mensaje = "Error: ${e.message}";
      }
      _mostrarDialog("Error de acceso", mensaje);
    } catch (e) {
      if (!mounted) return;
      _mostrarDialog("Error", "No se pudo iniciar sesión: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/icons/login.png",
                  width: 120,
                  height: 120,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: correo,
                  decoration: const InputDecoration(
                    labelText: "Correo",
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ), // TextField
                TextField(
                  controller: contrasena,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Contraseña",
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ), // TextField
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _login,
                  label: const Text("Login"),
                  icon: const Icon(Icons.login_outlined),
                ),
              ],
            ), // Column
          ), // Center
        ), // Container
      ), // Center
    ); // Scaffold
  }
}
