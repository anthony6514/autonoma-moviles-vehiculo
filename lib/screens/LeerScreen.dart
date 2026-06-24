import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/fondo_blur.dart';

class LeerScreen extends StatefulWidget {
  const LeerScreen({super.key});

  @override
  State<LeerScreen> createState() => _LeerScreenState();
}

class _LeerScreenState extends State<LeerScreen> {

  late Future<List<dynamic>> _futureAutos;

  @override
  void initState() {
    super.initState();
    _futureAutos = leerSupa();
  }

  Future<List<dynamic>> leerSupa() async {
    final data = await supabase
        .from('autos')
        .select();
    return data;
  }

  Widget lista() {
    return FutureBuilder(
      future: _futureAutos,
      builder: (context, snapshot) {

        if (snapshot.hasData) {
          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final auto = data[index];
              final double precio = (auto['precio'] as num).toDouble();

              return ListTile(
                leading: const Icon(Icons.directions_car),
                title: Text(auto['placa']),
                subtitle: Text(
                  "${auto['marca']}  ·  \$${precio.toStringAsFixed(2)}",
                  style: const TextStyle(color: Colors.greenAccent),
                ),
                trailing: IconButton(
                  onPressed: () => eliminar(auto['placa']),
                  icon: const Icon(Icons.delete),
                ), // IconButton
              ); // ListTile
            },
          ); // ListView.builder

        } else {
          return Text("no hay datos");
        }

      },  // builder
    ); // FutureBuilder
  }

  Future<void> eliminar(placa) async {
    await supabase
        .from('autos')
        .delete()
        .eq('placa', placa);

    setState(() {
      _futureAutos = leerSupa();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis Autos"),
        leading: IconButton(
          onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: FondoBlur(child: lista()),
    );
  }
}
