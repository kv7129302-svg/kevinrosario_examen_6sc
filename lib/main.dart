
import 'package:flutter/material.dart'; // Importa los componentes visuales de Flutter.
import 'login.dart'; // Importa la pantalla de Login.

// Función principal que inicia la aplicación.
void main() {
  runApp(const MyApp()); // Ejecuta la aplicación.
}

// Clase principal de la aplicación.
class MyApp extends StatelessWidget {
  // Constructor de la aplicación.
  const MyApp({super.key});

  // Construye la interfaz principal.
  @override
  Widget build(BuildContext context) {
    // Configura la aplicación.
    return MaterialApp(
      // Oculta la etiqueta de depuración.
      debugShowCheckedModeBanner: false,
      // Define el nombre de la aplicación.
      title: 'AgroInsumos',
      // Configura el tema visual.
      theme: ThemeData(
        // Establece el color principal verde.
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        // Activa Material Design 3.
        useMaterial3: true,
      ),
      // Establece Login como pantalla inicial.
      home: const LoginScreen(),
    );
  }
}
