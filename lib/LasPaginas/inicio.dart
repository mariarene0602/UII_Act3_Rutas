import 'package:flutter/material.dart';
import 'menu_lateral.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Canis Academia', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1A237E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const MenuLateral(),
      body: SingleChildScrollView( // Por si la info es mucha en pantallas chicas
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // TU LOGO (Desde GitHub)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/logo%20(2).png', 
                  width: 200, 
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              // INFORMACIÓN DEL NEGOCIO
              const Text(
                'CANIS ACADEMIA',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
              ),
              const Divider(indent: 50, endIndent: 50, thickness: 2),
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.location_on, color: Color(0xFF8D6E63)),
                      title: Text('Av. Adiestramiento 123, Cd. Juárez'),
                    ),
                    ListTile(
                      leading: Icon(Icons.phone, color: Color(0xFF8D6E63)),
                      title: Text('656 771 4723'),
                    ),
                    ListTile(
                      leading: Icon(Icons.email, color: Color(0xFF8D6E63)),
                      title: Text('mariahsz@gmail.com'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}