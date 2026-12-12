
import 'package:flutter/material.dart'; // Importa los componentes visuales de Flutter.

// Crea la pantalla de Registro de Cliente.
class RegistroScreen extends StatefulWidget {
  // Recibe el nombre del usuario que inició sesión.
  final String usuario;

  // Constructor que recibe obligatoriamente el usuario.
  const RegistroScreen({super.key, required this.usuario});

  // Crea el estado de la pantalla.
  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

// Define el estado del formulario de registro.
class _RegistroScreenState extends State<RegistroScreen> {
  // Controla el campo del nombre completo.
  final TextEditingController ctrlNombre = TextEditingController();

  // Controla el campo de la cédula.
  final TextEditingController ctrlCedula = TextEditingController();

  // Controla el campo de la ciudad.
  final TextEditingController ctrlCiudad = TextEditingController();

  // Guarda los datos que se mostrarán en pantalla.
  String datos = '';

  // Libera los controladores al cerrar la pantalla.
  @override
  void dispose() {
    // Libera el controlador del nombre.
    ctrlNombre.dispose();

    // Libera el controlador de la cédula.
    ctrlCedula.dispose();

    // Libera el controlador de la ciudad.
    ctrlCiudad.dispose();

    // Ejecuta la limpieza del estado.
    super.dispose();
  }

  // Construye la interfaz de Registro.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual.
    return Scaffold(
      // Crea la barra superior.
      appBar: AppBar(
        // Muestra el título solicitado.
        title: const Text('Registro de Cliente'),

        // Establece el color verde.
        backgroundColor: Colors.green,

        // Establece el color del título.
        foregroundColor: Colors.white,
      ),

      // Permite desplazar el formulario verticalmente.
      body: SingleChildScrollView(
        // Agrega espacio alrededor del contenido.
        padding: const EdgeInsets.all(20),

        // Organiza los elementos verticalmente.
        child: Column(
          // Estira los elementos horizontalmente.
          crossAxisAlignment: CrossAxisAlignment.stretch,

          // Define los componentes del formulario.
          children: [
            // Muestra el saludo con el usuario recibido.
            Text(
              // Construye el saludo personalizado.
              'Bienvenido, ${widget.usuario}',

              // Configura el estilo del saludo.
              style: const TextStyle(
                // Define el tamaño de letra.
                fontSize: 20,

                // Coloca el texto en negrita.
                fontWeight: FontWeight.bold,
              ),
            ),

            // Agrega espacio debajo del saludo.
            const SizedBox(height: 25),

            // Muestra la etiqueta del nombre.
            const Text('Nombre completo'),

            // Campo para escribir el nombre completo.
            TextField(
              // Conecta el controlador del nombre.
              controller: ctrlNombre,

              // Configura la decoración del campo.
              decoration: const InputDecoration(
                // Muestra una pista.
                hintText: 'Ingrese el nombre completo',

                // Dibuja un borde.
                border: OutlineInputBorder(),
              ),
            ),

            // Agrega espacio entre campos.
            const SizedBox(height: 15),

            // Muestra la etiqueta de la cédula.
            const Text('Cédula'),

            // Campo para escribir la cédula.
            TextField(
              // Conecta el controlador de la cédula.
              controller: ctrlCedula,

              // Configura el teclado numérico.
              keyboardType: TextInputType.number,

              // Configura la decoración.
              decoration: const InputDecoration(
                // Muestra una pista.
                hintText: 'Ingrese la cédula',

                // Dibuja un borde.
                border: OutlineInputBorder(),
              ),
            ),

            // Agrega espacio entre campos.
            const SizedBox(height: 15),

            // Muestra la etiqueta de la ciudad.
            const Text('Ciudad'),

            // Campo para escribir la ciudad.
            TextField(
              // Conecta el controlador de la ciudad.
              controller: ctrlCiudad,

              // Configura la decoración.
              decoration: const InputDecoration(
                // Muestra una pista.
                hintText: 'Ingrese la ciudad',

                // Dibuja un borde.
                border: OutlineInputBorder(),
              ),
            ),

            // Agrega espacio antes del botón.
            const SizedBox(height: 25),

            // Crea el botón para mostrar los datos.
            ElevatedButton(
              // Ejecuta la acción al presionar el botón.
              onPressed: () {
                // Actualiza la interfaz con los datos ingresados.
                setState(() {
                  // Construye el texto con los tres datos.
                  datos = 'Nombre: ${ctrlNombre.text}\n'
                      'Cédula: ${ctrlCedula.text}\n'
                      'Ciudad: ${ctrlCiudad.text}';
                });
              },

              // Define el texto del botón.
              child: const Text('Mostrar datos'),
            ),

            // Agrega espacio antes del resultado.
            const SizedBox(height: 25),

            // Muestra los datos solamente si existen.
            if (datos.isNotEmpty)
            // Presenta el resultado en pantalla.
              Text(
                // Muestra el contenido guardado.
                datos,

                // Configura el estilo del resultado.
                style: const TextStyle(
                  // Define el tamaño del texto.
                  fontSize: 17,

                  // Establece el color del texto.
                  color: Colors.black87,

                  // Define el espacio entre líneas.
                  height: 1.8,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
