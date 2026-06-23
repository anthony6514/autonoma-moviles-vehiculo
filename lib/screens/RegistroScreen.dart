import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final TextEditingController correo = TextEditingController();
  final TextEditingController contrasena = TextEditingController();
  final TextEditingController nick = TextEditingController();
  final TextEditingController edad = TextEditingController();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final DatabaseReference _db = FirebaseDatabase.instance.ref("usuarios");

  @override
  void dispose() {
    correo.dispose();
    contrasena.dispose();
    nick.dispose();
    edad.dispose();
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
                Navigator.pushNamedAndRemoveUntil(
                    context, "/", (route) => false);
              }
            },
            child: const Text("Aceptar"),
          ),
        ],
      ),
    );
  }

  Future<void> _registrar() async {
    if (correo.text.isEmpty || contrasena.text.isEmpty) {
      _mostrarDialog("Campos requeridos", "Correo y contraseña son obligatorios.");
      return;
    }

    try {
      // Crear usuario en Firebase Auth
      final credencial = await _auth.createUserWithEmailAndPassword(
        email: correo.text.trim(),
        password: contrasena.text.trim(),
      );

      final uid = credencial.user!.uid;

      // Guardar datos extra en Realtime Database
      await _db.child(uid).set({
        "correo": correo.text.trim(),
        "nick": nick.text.trim(),
        "edad": edad.text.trim(),
      });

      // Limpiar campos
      correo.clear();
      contrasena.clear();
      nick.clear();
      edad.clear();

      if (!mounted) return;
      _mostrarDialog(
        "Registro exitoso",
        "Tu cuenta fue creada. Ya puedes iniciar sesión.",
        exito: true,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      String mensaje;
      if (e.code == 'weak-password') {
        mensaje = "La contraseña es muy débil. Usa al menos 6 caracteres.";
      } else if (e.code == 'email-already-in-use') {
        mensaje = "El correo ya está registrado.";
      } else if (e.code == 'invalid-email') {
        mensaje = "El formato del correo no es válido.";
      } else {
        mensaje = "Error: ${e.message}";
      }
      _mostrarDialog("Error de registro", mensaje);
    } catch (e) {
      if (!mounted) return;
      _mostrarDialog("Error", "No se pudo registrar: $e");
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
                  "assets/icons/registro.png",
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
                TextField(
                  controller: nick,
                  decoration: const InputDecoration(
                    labelText: "Nick",
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ), // TextField
                TextField(
                  controller: edad,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Edad",
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                ), // TextField
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _registrar,
                  label: const Text("Registro"),
                  icon: const Icon(Icons.app_registration_outlined),
                ),
              ],
            ), // Column
          ), // Center
        ), // Container
      ), // Center
    ); // Scaffold
  }
}
