import 'package:flutter/material.dart';
import '../widgets/menu_lateral.dart';

class PaginaRastreo extends StatelessWidget {
  const PaginaRastreo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rastreo de Pedido')),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             const Text('Estado de tu envío: En camino', style: TextStyle(fontSize: 20, color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
             const SizedBox(height: 30),
             Image.network(
              'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/rastreo.jpg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}