import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class LeerScreen extends StatelessWidget {
  const LeerScreen({super.key});

  Future<List<dynamic>> leerFire() async {
    final ref = FirebaseDatabase.instance.ref();
    final snapshot = await ref.child('vehiculos/').get();

    if (snapshot.exists) {
      print(snapshot.value);

      return snapshot.children
          .where((child) => child.value is Map) // filtra entradas que no son vehículos
          .map((child) {
            final data = Map.from(child.value as Map);
            return {
              "placa": data['placa'] ?? '',
              "marca": data['marca'] ?? '',
              "precio": data['precio'] ?? '',
            };
          }).toList();
    } else {
      return [];
    }
  }

  Widget lista() {
    return FutureBuilder(
      future: leerFire(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];

              return ListTile(
                title: Text(item['placa']),
                subtitle: Text("${item['marca']} — \$${item['precio']}"),
              ); // ListTile
            },
          ); // ListView.builder
        } else {
          return const Text("No HAY DATA");
        }
      },
    ); // FutureBuilder
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mis Vehículos")),
      body: lista(),
    ); // Scaffold
  }
}
