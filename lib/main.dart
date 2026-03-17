import 'package:flutter/material.dart';
import 'laspaginas/inicio.dart';
import 'laspaginas/productos.dart';
import 'laspaginas/perfil.dart';
import 'laspaginas/rastreo.dart';

void main() {
  runApp(const CompuCompraApp());
}

class CompuCompraApp extends StatelessWidget {
  const CompuCompraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Compucompra',
      theme: ThemeData(
        primaryColor: const Color(0xFF0D47A1), // Azul oscuro elegante
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D47A1),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      // Definición de Rutas Nombradas
      initialRoute: '/inicio',
      routes: {
        '/inicio': (context) => const PaginaInicio(),
        '/productos': (context) => const PaginaProductos(),
        '/perfil': (context) => const PaginaPerfil(),
        '/rastreo': (context) => const PaginaRastreo(),
      },
    );
  }
}