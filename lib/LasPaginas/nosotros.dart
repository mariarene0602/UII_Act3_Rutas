import 'package:flutter/material.dart';
import 'menu_lateral.dart';

class NosotrosPage extends StatelessWidget {
  const NosotrosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nosotros', style: TextStyle(color: Colors.white)), 
        backgroundColor: Color(0xFF1A237E),
        iconTheme: const IconThemeData(color: Colors.white),
        ),
      drawer: const MenuLateral(),
      body: Center(
        child: Image.network('https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/nosotros.jpg', width: 200, height: 200),
      ),
    );
  }
}