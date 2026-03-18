import 'package:flutter/material.dart';
import 'menu_lateral.dart';

class TestimoniosPage extends StatelessWidget {
  const TestimoniosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Testimonios', style: TextStyle(color: Colors.white)), backgroundColor: Color(0xFF8D6E63), iconTheme: const IconThemeData(color: Colors.white)),
      drawer: const MenuLateral(),
      body: Center(
        child: Image.network('https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/testimonios.jpg', width: 200, height: 200),
      ),
    );
  }
}