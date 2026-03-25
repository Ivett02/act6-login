import 'package:flutter/material.dart';
// Importamos las pantallas usando la ruta relativa
import 'screens/bienvenida_screen.dart';
import 'screens/registro_screen.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const TintaYHojasApp());
}

class TintaYHojasApp extends StatelessWidget {
  const TintaYHojasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tinta & Hojas',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAF2E1),
        primaryColor: const Color(0xFF630E16),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const BienvenidaScreen(),
        '/registro': (context) => const RegistroScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}