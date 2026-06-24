import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/WelcomeScreen.dart';
import 'screens/LoginScreen.dart';
import 'screens/RegistroScreen.dart';
import 'screens/HomeScreen.dart';
import 'screens/LeerScreen.dart';

SupabaseClient get supabase => Supabase.instance.client;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://wglteewcbqfcamepkfqo.supabase.co',
    publishableKey: 'sb_publishable_RvtxZZmbFdYfiZ5RUTSa1A_3ErmQqHK',
  );

  runApp(const AppSupabase());
}

class AppSupabase extends StatelessWidget {
  const AppSupabase({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      initialRoute: '/',
      routes: {
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/registro': (context) => const RegistroScreen(),
        '/home': (context) => const HomeScreen(),
        '/leer': (context) => const LeerScreen(),
      },
    );
  }
}
