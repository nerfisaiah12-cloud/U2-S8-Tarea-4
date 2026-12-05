// Importa los componentes visuales necesarios de Flutter.
import 'package:flutter/material.dart';

// Define el color verde claro de la pantalla Perfil.
const Color verdePerfil = Color(0xFF8BCB9B);

// Crea la pantalla de Perfil.
class PerfilScreen extends StatelessWidget {
  // Declara la variable que recibe el nombre del usuario.
  final String usuario;

  // Define el constructor que exige recibir el nombre del usuario.
  const PerfilScreen({super.key, required this.usuario});

  // Construye la interfaz de la pantalla.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual de la pantalla.
    return Scaffold(
      // Establece el fondo blanco.
      backgroundColor: Colors.white,
      // Crea la barra superior de la pantalla.
      appBar: AppBar(
        // Muestra el título Perfil.
        title: const Text('Perfil'),
        // Establece el color verde claro.
        backgroundColor: verdePerfil,
        // Define el color de los elementos de la barra.
        foregroundColor: Colors.black87,
        // Elimina la sombra de la barra.
        elevation: 0,
      ), // Finaliza AppBar.
      // Centra el contenido de la pantalla.
      body: Center(
        // Organiza el contenido verticalmente.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          // Define los elementos de la pantalla.
          children: [
            // Muestra el ícono de cuenta del usuario.
            const Icon(
              // Selecciona el ícono de perfil.
              Icons.account_circle,
              // Define el tamaño del ícono.
              size: 100,
              // Establece el color azul.
              color: Colors.blue,
            ), // Finaliza Icon.
            // Agrega espacio debajo del ícono.
            const SizedBox(height: 20),
            // Muestra el título de los datos.
            const Text(
              // Escribe el título de la sección.
              'Datos del usuario',
              // Configura el estilo del título.
              style: TextStyle(
                // Define el tamaño de letra.
                fontSize: 20,
                // Coloca el texto en negrita.
                fontWeight: FontWeight.bold,
              ), // Finaliza TextStyle.
            ), // Finaliza Text.
            // Agrega espacio antes de mostrar el nombre.
            const SizedBox(height: 12),
            // Muestra el nombre recibido desde Login.
            Text(
              // Presenta el valor de la variable usuario.
              'Usuario: $usuario',
              // Configura el estilo del nombre.
              style: const TextStyle(
                // Define el tamaño de letra.
                fontSize: 16,
                // Establece un color gris oscuro.
                color: Colors.black54,
              ), // Finaliza TextStyle.
            ), // Finaliza Text.
          ], // Finaliza children.
        ), // Finaliza Column.
      ), // Finaliza Center.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza PerfilScreen.
