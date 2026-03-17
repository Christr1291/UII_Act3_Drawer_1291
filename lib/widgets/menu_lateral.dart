import 'package:flutter/material.dart';

class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF0D47A1),
              image: DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1550684848-fac1c5b4e853?q=80&w=2070&auto=format&fit=crop', // Fondo sutil abstracto azul
                ),
                fit: BoxFit.cover,
                opacity: 0.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Imagen del negocio
                Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    image: DecorationImage(
                      image: NetworkImage('https://raw.githubusercontent.com/Christr1291/imagenes_de_github/refs/heads/main/557046290-96b52817-1769-49bb-b32d-5528120eb4c8.png'),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Compucompra',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Av. Tecnológica 404, Ciudad Tech',
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
                const Text(
                  'Tel: +52 555 123 4567 | contacto@compucompra.com',
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
              ],
            ),
          ),
          _crearItem(context, Icons.home_rounded, 'Inicio', '/inicio'),
          _crearItem(context, Icons.computer_rounded, 'Productos', '/productos'),
          _crearItem(context, Icons.person_rounded, 'Mi Perfil', '/perfil'),
          _crearItem(context, Icons.local_shipping_rounded, 'Rastreo de Pedido', '/rastreo'),
        ],
      ),
    );
  }

  // Método auxiliar para crear ListTiles limpios y funcionales
  Widget _crearItem(BuildContext context, IconData icono, String texto, String ruta) {
    return ListTile(
      leading: Icon(icono, color: const Color(0xFF1565C0)),
      title: Text(texto, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      onTap: () {
        // Usamos pushReplacementNamed para no acumular pantallas en la memoria
        Navigator.pushReplacementNamed(context, ruta);
      },
    );
  }
}