import 'package:flutter/material.dart';
import '../widgets/menu_lateral.dart';

class PaginaPerfil extends StatelessWidget {
  const PaginaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Perfil')),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Configuración de Cuenta', style: TextStyle(fontSize: 22, color: Color(0xFF0D47A1))),
            const SizedBox(height: 30),
            ClipOval(
              child: Image.network(
                'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/inicio.jpg',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}