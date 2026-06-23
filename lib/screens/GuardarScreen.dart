import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class GuardarScreen extends StatelessWidget {
  const GuardarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guardar")),
      body: formulario(context),
    );
  }
}

Widget formulario(BuildContext context) {
  TextEditingController placa = TextEditingController();
  TextEditingController marca = TextEditingController();
  TextEditingController precio = TextEditingController();

  Future<void> guardarFire() async {
    final ref = FirebaseDatabase.instance.ref();
    await ref.child('vehiculos/').push().set({
      "placa": placa.text.trim(),
      "marca": marca.text.trim(),
      "precio": precio.text.trim(),
    });
    placa.clear();
    marca.clear();
    precio.clear();
  }

  return Center(
    child: Container(
      width: 350,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: placa,
            decoration: const InputDecoration(labelText: "Placa"),
          ),
          TextField(
            controller: marca,
            decoration: const InputDecoration(labelText: "Marca"),
          ),
          TextField(
            controller: precio,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Precio"),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => guardarFire(),
            child: const Text("Guardar"),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: () => Navigator.pushNamed(context, "/leer"),
            icon: const Icon(Icons.list_alt_outlined),
            label: const Text("Leer"),
          ),
        ],
      ),
    ),
  );
}
