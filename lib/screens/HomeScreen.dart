import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/fondo_blur.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController placa = TextEditingController();
  final TextEditingController marca = TextEditingController();
  final TextEditingController precio = TextEditingController();

  @override
  void dispose() {
    placa.dispose();
    marca.dispose();
    precio.dispose();
    super.dispose();
  }

  Future<void> guardar() async {
    if (placa.text.isEmpty || marca.text.isEmpty || precio.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    await supabase.from('autos').insert({
      'placa': placa.text,
      'marca': marca.text,
      'precio': double.parse(precio.text),
      'user_id': supabase.auth.currentUser!.id,
    });

    placa.clear();
    marca.clear();
    precio.clear();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Auto guardado")),
      );
    }
  }

  Future<void> _cerrarSesion() async {
    await supabase.auth.signOut();
    if (mounted) Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(supabase.auth.currentUser?.email ?? 'Autos'),
        actions: [
          IconButton(
            onPressed: _cerrarSesion,
            icon: const Icon(Icons.logout),
            tooltip: "Cerrar sesión",
          ),
        ],
      ),
      body: FondoBlur(
        child: Center(
          child: Container(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: placa,
                  decoration: const InputDecoration(
                    labelText: "Placa",
                    prefixIcon: Icon(Icons.pin_outlined),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: marca,
                  decoration: const InputDecoration(
                    labelText: "Marca",
                    prefixIcon: Icon(Icons.directions_car_outlined),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: precio,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: "Precio",
                    prefixIcon: Icon(Icons.attach_money),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: guardar,
                  label: const Text("Guardar"),
                  icon: const Icon(Icons.save_outlined),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/leer'),
                  label: const Text("Leer"),
                  icon: const Icon(Icons.list_outlined),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
