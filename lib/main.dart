import 'package:flutter/material.dart';
import 'LasPaginas/inicio.dart';
import 'LasPaginas/cursos.dart';
import 'LasPaginas/nosotros.dart';
import 'LasPaginas/testimonios.dart';
import 'LasPaginas/comprar_curso.dart';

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
        '/': (context) => const InicioPage(),
        '/cursos': (context) => const CursosPage(),
        '/nosotros': (context) => const NosotrosPage(),
        '/testimonios': (context) => const TestimoniosPage(),
        '/comprar': (context) => const ComprarCursoPage(),
      },
    );
  }
}