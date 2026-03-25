import 'package:flutter/material.dart';

class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color colorVino = Color(0xFF630E16);

    return Scaffold(
      body: SingleChildScrollView( // Evita el error de tamaño
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Bienvenido", 
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: colorVino)),
              const SizedBox(height: 20),
              // CONTENEDOR CONTROLADO PARA LA IMAGEN
              SizedBox(
                height: 200, // Altura máxima controlada
                child: Image.network(
                  "https://raw.githubusercontent.com/Ivett02/imagenes-para-flutter-6J-11-febrero-2026/refs/heads/main/descarga%20(1).jfif",
                  fit: BoxFit.contain, // La imagen se ajusta sin salirse
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                "Tinta & Hojas te ofrece experiencias literarias extraordinarias.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
              const SizedBox(height: 40),
              _boton(context, "Iniciar Sesión", colorVino, Colors.white, '/login'),
              const SizedBox(height: 15),
              _boton(context, "Registrarse", Colors.transparent, colorVino, '/registro', esBordeado: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _boton(BuildContext context, String texto, Color fondo, Color textoColor, String ruta, {bool esBordeado = false}) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, ruta),
        style: ElevatedButton.styleFrom(
          backgroundColor: fondo,
          side: esBordeado ? const BorderSide(color: Color(0xFF630E16), width: 2) : null,
          elevation: esBordeado ? 0 : 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        ),
        child: Text(texto, style: TextStyle(color: textoColor, fontWeight: FontWeight.bold)),
      ),
    );
  }
}