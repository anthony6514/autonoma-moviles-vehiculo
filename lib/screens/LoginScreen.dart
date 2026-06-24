import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../main.dart';
import '../widgets/fondo_blur.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _correo = TextEditingController();
  final TextEditingController _contrasena = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    _correo.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_correo.text.trim().isEmpty || _contrasena.text.trim().isEmpty) {
      _mostrarMensaje("Por favor completa todos los campos");
      return;
    }

    setState(() => _cargando = true);

    try {
      final AuthResponse res = await supabase.auth.signInWithPassword(
        email: _correo.text.trim(),
        password: _contrasena.text.trim(),
      );

      final Session? session = res.session;
      final User? user = res.user;

      if (mounted) {
        if (session != null && user != null) {
          Navigator.pushReplacementNamed(context, "/home");
        } else {
          _mostrarMensaje("No se pudo iniciar sesión. Intenta de nuevo.");
        }
      }
    } on AuthException catch (e) {
      _mostrarMensaje(e.message);
    } catch (e) {
      _mostrarMensaje("Error inesperado: $e");
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  void _mostrarMensaje(String mensaje) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FondoBlur(
        child: Center(
          child: Container(
            width: 300,
            child: Center(child: _formulario()),
          ),
        ),
      ),
    ); // Scaffold
  }

  Widget _formulario() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _correo,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: "Correo",
            prefixIcon: Icon(Icons.email_outlined),
          ),
        ),
        TextField(
          controller: _contrasena,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: "Contraseña",
            prefixIcon: Icon(Icons.lock_outline),
          ),
        ),
        const SizedBox(height: 16),
        _cargando
            ? const CircularProgressIndicator()
            : FilledButton.icon(
                onPressed: _login,
                label: const Text("Login"),
                icon: const Icon(Icons.login_outlined),
              ),
        TextButton(
          onPressed: () => Navigator.pushReplacementNamed(context, "/registro"),
          child: const Text("¿No tienes cuenta? Regístrate"),
        ),
      ],
    ); // Column
  }
}
