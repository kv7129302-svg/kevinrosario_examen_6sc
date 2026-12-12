
import 'package:flutter/material.dart'; // Importa los componentes visuales de Flutter.
import 'registro.dart'; // Importa la pantalla de registro de clientes.

// Crea la pantalla de inicio de sesión.
class LoginScreen extends StatefulWidget {
  // Constructor de la pantalla Login.
  const LoginScreen({super.key});

  // Crea el estado de la pantalla.
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Define el estado de la pantalla Login.
class _LoginScreenState extends State<LoginScreen> {
  // Controla el campo donde se escribe el usuario.
  final TextEditingController ctrlUsuario = TextEditingController();

  // Controla el campo donde se escribe la contraseña.
  final TextEditingController ctrlClave = TextEditingController();

  // Libera los controladores cuando se cierra la pantalla.
  @override
  void dispose() {
    // Libera el controlador del usuario.
    ctrlUsuario.dispose();

    // Libera el controlador de la contraseña.
    ctrlClave.dispose();

    // Ejecuta la liberación del estado.
    super.dispose();
  }

  // Construye la interfaz de Login.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual de la pantalla.
    return Scaffold(
      // Crea la barra superior.
      appBar: AppBar(
        // Muestra el título solicitado.
        title: const Text('Acceso · AgroInsumos'),

        // Establece el color verde.
        backgroundColor: Colors.green,

        // Cambia el color del texto de la barra.
        foregroundColor: Colors.white,
      ),

      // Organiza los elementos de la pantalla.
      body: Padding(
        // Agrega espacio alrededor del contenido.
        padding: const EdgeInsets.all(20),

        // Coloca los elementos verticalmente.
        child: Column(
          // Centra los elementos horizontalmente.
          crossAxisAlignment: CrossAxisAlignment.stretch,

          // Define los componentes del formulario.
          children: [
            // Agrega un espacio superior.
            const SizedBox(height: 40),

            // Muestra la etiqueta del usuario.
            const Text('Usuario'),

            // Agrega el campo para escribir el usuario.
            TextField(
              // Conecta el controlador del usuario.
              controller: ctrlUsuario,

              // Configura la decoración del campo.
              decoration: const InputDecoration(
                // Muestra una pista dentro del campo.
                hintText: 'Escribe kevinrosario',

                // Dibuja un borde alrededor del campo.
                border: OutlineInputBorder(),

                // Muestra un icono de persona.
                prefixIcon: Icon(Icons.person),
              ),
            ),

            // Agrega espacio entre los campos.
            const SizedBox(height: 20),

            // Muestra la etiqueta de contraseña.
            const Text('Contraseña'),

            // Agrega el campo para escribir la contraseña.
            TextField(
              // Conecta el controlador de la contraseña.
              controller: ctrlClave,

              // Oculta los caracteres de la contraseña.
              obscureText: true,

              // Configura la decoración del campo.
              decoration: const InputDecoration(
                // Muestra una pista dentro del campo.
                hintText: 'Escribe tu contraseña',

                // Dibuja un borde alrededor del campo.
                border: OutlineInputBorder(),

                // Muestra un icono de candado.
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            // Agrega espacio antes del botón.
            const SizedBox(height: 30),

            // Crea el botón para ingresar.
            ElevatedButton(
              // Define la acción al presionar el botón.
              onPressed: () {
                // Lee el usuario escrito y elimina espacios externos.
                String usuario = ctrlUsuario.text.trim();

                // Lee la contraseña escrita.
                String clave = ctrlClave.text;

                // Comprueba si las credenciales son correctas.
                if (usuario.toLowerCase() == 'kevinrosario' &&
                    clave == '1234') {
                  // Navega a la pantalla de registro.
                  Navigator.push(
                    // Utiliza el contexto actual.
                    context,

                    // Construye la ruta hacia Registro.
                    MaterialPageRoute(
                      // Envía el usuario a la pantalla siguiente.
                      builder: (context) =>
                          RegistroScreen(usuario: usuario),
                    ),
                  );
                } else {
                  // Muestra un aviso si los datos son incorrectos.
                  ScaffoldMessenger.of(context).showSnackBar(
                    // Define el mensaje de error.
                    const SnackBar(
                      content: Text('Usuario o contraseña incorrectos'),
                    ),
                  );
                }
              },

              // Configura el aspecto del botón.
              child: const Text('Ingresar'),
            ),
          ],
        ),
      ),
    );
  }
}
