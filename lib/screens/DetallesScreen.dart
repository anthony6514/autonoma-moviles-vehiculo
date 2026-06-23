import 'package:flutter/material.dart';

class DetallesScreen extends StatelessWidget {
  const DetallesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Recibe los datos del vehículo desde LeerScreen
    final v = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(title: const Text("Detalles del Vehículo")),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.directions_car, size: 64),
                const SizedBox(height: 16),
                _fila("Placa", v['placa']),
                _fila("Marca", v['marca']),
                _fila("Precio", "\$${v['precio']}"),
                _fila("Fecha", v['fecha'].toString().substring(0, 10)),
              ],
            ),
          ),
        ),
      ),
    ); // Scaffold
  }

  Widget _fila(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(valor, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
