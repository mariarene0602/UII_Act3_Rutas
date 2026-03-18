# myapp

CANIS ACADEMIA - Flutter App 🐾

DartPad
Lenguaje Dart Flutter. Crea una app para CANIS ACADEMIA en un solo archivo main.dart. Configura un Drawer con un encabezado sencillo que diga "MENÚ" y 5 opciones (Inicio, Cursos, Nosotros, Testimonios y Comprar curso) usando ListTile para navegar con rutas nombradas. La Pantalla de Inicio debe mostrar en su cuerpo (body) el logo del negocio de 200x200 px desde la red, el nombre de la empresa, dirección, teléfono 656 771 4723 y correo mariahsz@gmail.com. Cada página adicional debe tener un color de AppBar distinto y una imagen de 200x200 píxeles centrada traída desde GitHub (deja el espacio para la URL). Asegúrate de que todas las pantallas secundarias tengan su flechita o botón para regresar al inicio.

Código de Dart:
import 'package:flutter/material.dart';

void main() => runApp(const CanisApp());

class CanisApp extends StatelessWidget {
  const CanisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Canis Academia',
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaInicio(),
        '/cursos': (context) => const PantallaDetalle(titulo: 'Cursos', color: Color(0xFF8D6E63), url:'https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/cursos.jpg'),
        '/nosotros': (context) => const PantallaDetalle(titulo: 'Nosotros', color: Color(0xFF1A237E), url: 'https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/nosotros.jpg'),
        '/testimonios': (context) => const PantallaDetalle(titulo: 'Testimonios', color: Color(0xFF8D6E63), url: 'https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/testimonios.jpg'),
        '/comprar': (context) => const PantallaDetalle(titulo: 'Comprar Curso', color: Color(0xFF1A237E), url: 'https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/comprarcurso.webp'),
      },
    );
  }
}

// --- PANTALLA DE INICIO (Con toda la información) ---
class PantallaInicio extends StatelessWidget {
  const PantallaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Canis Academia', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1A237E),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const MenuLateral(),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // TU LOGO 200x200
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://raw.githubusercontent.com/mariarene0602/Imagenes-pantalla/refs/heads/main/logo%20(2).png', // PON TU LINK AQUÍ
                  width: 200, height: 200, fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.pets, size: 100, color: Color(0xFF1A237E)),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'CANIS ACADEMIA',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 50),
                child: Divider(thickness: 2, color: Color(0xFF8D6E63)),
              ),
              const SizedBox(height: 10),
              // INFORMACIÓN DE CONTACTO EN EL CUERPO
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  elevation: 4,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- PANTALLA DETALLE (Para las otras secciones) ---
class PantallaDetalle extends StatelessWidget {
  final String titulo;
  final Color color;
  final String url;

  const PantallaDetalle({super.key, required this.titulo, required this.color, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo, style: const TextStyle(color: Colors.white)),
        backgroundColor: color,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(titulo, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                url, // PON TU LINK DE GITHUB AQUÍ
                width: 200, height: 200, fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.image, size: 150, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
              icon: const Icon(Icons.home),
              label: const Text('Volver al Inicio'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: color),
            )
          ],
        ),
      ),
    );
  }
}

// --- MENÚ LATERAL (DRAWER LIMPIO) ---
class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF1A237E)),
            child: Center(
              child: Text(
                'MENÚ DE OPCIONES',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          _crearItem(context, Icons.home, 'Inicio', '/'),
          _crearItem(context, Icons.school, 'Cursos', '/cursos'),
          _crearItem(context, Icons.people, 'Nosotros', '/nosotros'),
          _crearItem(context, Icons.star, 'Testimonios', '/testimonios'),
          _crearItem(context, Icons.shopping_cart, 'Comprar Curso', '/comprar'),
        ],
      ),
    );
  }

  Widget _crearItem(BuildContext context, IconData icono, String texto, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF8D6E63)),
      title: Text(texto, style: const TextStyle(fontSize: 16)),
      onTap: () => Navigator.pushReplacementNamed(context, ruta),
    );
  }
}



Firebase Studio
Lenguaje Dart Flutter. Genera la estructura de una app para CANIS ACADEMIA dividida en archivos. El main.dart debe contener las rutas nombradas y el inicio de la app. Crea una carpeta llamada "LasPaginas" y dentro genera archivos independientes para: inicio.dart (donde aparecerá toda la información de contacto y logo de 200x200), cursos.dart, nosotros.dart, testimonios.dart, comprar_curso.dart y un archivo menu_lateral.dart. El menú lateral debe ser un widget reutilizable minimalista con solo las opciones de navegación. Cada archivo en "LasPaginas" debe tener su propio código, su Scaffold, llamar al menu_lateral.dart y mostrar una imagen de 200x200 px centrada desde GitHub diferente para cada sección. La navegación debe ser mediante rutas nombradas y permitir regresar al inicio fácilmente.

📁 Estructura del Proyecto (Firebase Studio)
Plaintext
lib/
├── main.dart
└── LasPaginas/
    ├── menu_lateral.dart
    ├── inicio.dart
    ├── cursos.dart
    ├── nosotros.dart
    ├── testimonios.dart
    └── comprar_curso.dart

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
