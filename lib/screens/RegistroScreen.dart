import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../main.dart';
import '../widgets/fondo_blur.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final TextEditingController _correo = TextEditingController();
  final TextEditingController _contrasena = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    _correo.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  Future<void> _registro() async {
    if (_correo.text.trim().isEmpty || _contrasena.text.trim().isEmpty) {
      _mostrarMensaje("Por favor completa todos los campos");
      return;
    }

    if (_contrasena.text.trim().length < 6) {
      _mostrarMensaje("La contraseña debe tener al menos 6 caracteres");
      return;
    }

    setState(() => _cargando = true);

    try {
      final AuthResponse res = await supabase.auth.signUp(
        email: _correo.text.trim(),
        password: _contrasena.text.trim(),
      );

      final User? user = res.user;

      if (mounted) {
        if (user != null) {
          _mostrarMensaje("Cuenta creada. ¡Bienvenido! Inicia sesión ahora.");
          Navigator.pushReplacementNamed(context, "/login");
        } else {
          _mostrarMensaje("No se pudo crear la cuenta. Intenta de nuevo.");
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
                onPressed: _registro,
                label: const Text("Registro"),
                icon: const Icon(Icons.app_registration_outlined),
              ),
        TextButton(
          onPressed: () => Navigator.pushReplacementNamed(context, "/login"),
          child: const Text("¿Ya tienes cuenta? Inicia sesión"),
        ),
      ],
    ); // Column
  }
}
