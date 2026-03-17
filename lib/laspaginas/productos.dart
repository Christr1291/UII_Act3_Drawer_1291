import 'package:flutter/material.dart';
import '../widgets/menu_lateral.dart';

class PaginaProductos extends StatelessWidget {
  const PaginaProductos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuestros Productos')),
      drawer: const MenuLateral(),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              _imagenProducto('https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557047558-64f097b8-b234-4550-bb07-cf7f3504c1c3.png'),
              const SizedBox(height: 20),
              _imagenProducto('https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/Tipos-de-torres-chasis-o-cajas-para-PC-4.jpg'),
              const SizedBox(height: 20),
              _imagenProducto('https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557047869-0171fd28-cdcb-4dea-85ca-f2058c26a4f0.png'),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imagenProducto(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15), // Toque elegante
      child: Image.network(
        url,
        width: 200,
        height: 200,
        fit: BoxFit.cover,
      ),
    );
  }
}