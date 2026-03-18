import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Encabezado más corto y limpio
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF1A237E)),
            child: Center(
              child: Text(
                'MENÚ',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          _crearItem(context, Icons.home, 'Inicio', '/'),
          _crearItem(context, Icons.school, 'Cursos', '/cursos'),
          _crearItem(context, Icons.info, 'Nosotros', '/nosotros'),
          _crearItem(context, Icons.star, 'Testimonios', '/testimonios'),
          _crearItem(context, Icons.shopping_cart, 'Comprar Curso', '/comprar'),
        ],
      ),
    );
  }

  Widget _crearItem(BuildContext context, IconData icono, String texto, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF8D6E63)),
      title: Text(texto),
      onTap: () {
        Navigator.pop(context); 
        Navigator.pushReplacementNamed(context, ruta);
      },
    );
  }
}