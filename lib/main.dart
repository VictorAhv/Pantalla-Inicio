import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App de Películas',
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false, // Quita la etiqueta de debug
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo desde la web
          SizedBox.expand(
            child: Image.network(
  'https://picsum.photos/800/600', // genera una imagen aleatoria
  fit: BoxFit.cover,
)

            
          ),

          // Capa semitransparente para mejorar visibilidad del texto
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // Texto centrado
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Mi App de Películas',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
