import 'package:flutter/material.dart';
import '../widgets/menu_lateral.dart';

class PaginaInicio extends StatelessWidget {
  const PaginaInicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      drawer: const MenuLateral(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a Compucompra', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
            const SizedBox(height: 30),
            Image.network(
              'https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/retrato-de-un-joven-sonriente-feliz-y-apuesto-empresario-aut%C3%B3nomo-que-trabaja-desde-su-oficina-en-una-laptop-independiente-casa-202854209.webp',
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