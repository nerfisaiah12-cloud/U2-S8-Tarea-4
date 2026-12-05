// Importa los componentes visuales necesarios de Flutter.
import 'package:flutter/material.dart';

// Define el color verde claro de la pantalla Configuración.
const Color verdeConfiguracion = Color(0xFF8BCB9B);
// Define el color verde oscuro utilizado en los íconos.
const Color verdeConfiguracionOscuro = Color(0xFF267448);

// Crea la pantalla Configuración con controles interactivos.
class ConfiguracionScreen extends StatefulWidget {
  // Define el constructor de la pantalla Configuración.
  const ConfiguracionScreen({super.key});

  // Crea el estado que controla los interruptores.
  @override
  State<ConfiguracionScreen> createState() => _ConfiguracionScreenState();
} // Finaliza ConfiguracionScreen.

// Define el estado de la pantalla Configuración.
class _ConfiguracionScreenState extends State<ConfiguracionScreen> {
  // Guarda si las notificaciones están activadas.
  bool notificaciones = true;
  // Guarda si el modo oscuro está activado.
  bool modoOscuro = false;
  // Guarda si el sonido está activado.
  bool sonido = true;

  // Construye la interfaz de Configuración.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual de la pantalla.
    return Scaffold(
      // Cambia el fondo según el estado del modo oscuro.
      backgroundColor: modoOscuro ? const Color(0xFF202020) : Colors.white,
      // Crea la barra superior de la pantalla.
      appBar: AppBar(
        // Muestra el título Configuración.
        title: const Text('Configuración'),
        // Establece el color de la barra según el modo seleccionado.
        backgroundColor: verdeConfiguracion,
        // Define el color de los elementos de la barra.
        foregroundColor: Colors.black87,
        // Elimina la sombra de la barra.
        elevation: 0,
      ), // Finaliza AppBar.
      // Organiza el contenido de la pantalla en una lista.
      body: ListView(
        // Define el espacio interno de la lista.
        padding: const EdgeInsets.symmetric(vertical: 12),
        // Contiene el encabezado y los controles interactivos.
        children: [
          // Muestra el ícono principal de configuración.
          const Icon(
            // Selecciona el ícono de ajustes.
            Icons.settings,
            // Define el tamaño del ícono.
            size: 65,
            // Establece el color verde oscuro.
            color: verdeConfiguracionOscuro,
          ), // Finaliza Icon.
          // Muestra el título de la pantalla.
          Padding(
            // Agrega espacio alrededor del título.
            padding: const EdgeInsets.all(12),
            // Centra el texto del encabezado.
            child: Text(
              // Escribe el nombre de la sección.
              'Configuración',
              // Configura el estilo del encabezado.
              style: TextStyle(
                // Define el tamaño del texto.
                fontSize: 20,
                // Coloca el texto en negrita.
                fontWeight: FontWeight.bold,
                // Ajusta el color según el modo seleccionado.
                color: modoOscuro ? Colors.white : Colors.black87,
              ), // Finaliza TextStyle.
              // Centra el texto horizontalmente.
              textAlign: TextAlign.center,
            ), // Finaliza Text.
          ), // Finaliza Padding.
          // Crea el control para activar o desactivar notificaciones.
          SwitchListTile(
            // Muestra el nombre del control.
            title: Text(
              'Notificaciones',
              style: TextStyle(
                color: modoOscuro ? Colors.white : Colors.black87,
              ),
            ),
            // Muestra una descripción del control.
            subtitle: Text(
              'Activar o desactivar notificaciones',
              style: TextStyle(
                color: modoOscuro ? Colors.white : Colors.black87,
              ),
            ),
            // Muestra el estado actual del interruptor.
            value: notificaciones,
            // Actualiza el estado cuando se cambia el interruptor.
            onChanged: (valor) {
              // Actualiza la variable y reconstruye la pantalla.
              setState(() {
                // Guarda el nuevo estado de las notificaciones.
                notificaciones = valor;
              }); // Finaliza setState.
            }, // Finaliza onChanged.
            // Establece el color activo del interruptor.
            activeThumbColor: verdeConfiguracionOscuro,
            // Cambia el color del texto según el modo seleccionado.
            tileColor: modoOscuro ? const Color(0xFF303030) : Colors.white,
          ), // Finaliza SwitchListTile.
          // Crea el control para activar o desactivar el modo oscuro.
          SwitchListTile(
            // Muestra el nombre del control.
            title: Text(
              'Modo oscuro',
              style: TextStyle(
                color: modoOscuro ? Colors.white : Colors.black87,
              ),
            ),
            // Muestra una descripción del control.
            subtitle: Text(
              'Cambiar el fondo de esta pantalla',
              style: TextStyle(
                color: modoOscuro ? Colors.white : Colors.black87,
              ),
            ),
            // Muestra el estado actual del interruptor.
            value: modoOscuro,
            // Actualiza el estado cuando se cambia el interruptor.
            onChanged: (valor) {
              // Actualiza la variable y reconstruye la pantalla.
              setState(() {
                // Guarda el nuevo estado del modo oscuro.
                modoOscuro = valor;
              }); // Finaliza setState.
            }, // Finaliza onChanged.
            // Establece el color activo del interruptor.
            activeThumbColor: verdeConfiguracionOscuro,
            // Cambia el color del texto según el modo seleccionado.
            tileColor: modoOscuro ? const Color(0xFF303030) : Colors.white,
          ), // Finaliza SwitchListTile.
          // Crea el control para activar o desactivar el sonido.
          SwitchListTile(
            // Muestra el nombre del control.
            title: Text(
              'Sonido',
              style: TextStyle(
                color: modoOscuro ? Colors.white : Colors.black87,
              ),
            ),
            // Muestra una descripción del control.
            subtitle: Text(
              'Activar o desactivar sonidos',
              style: TextStyle(
                color: modoOscuro ? Colors.white : Colors.black87,
              ),
            ),
            // Muestra el estado actual del interruptor.
            value: sonido,
            // Actualiza el estado cuando se cambia el interruptor.
            onChanged: (valor) {
              // Actualiza la variable y reconstruye la pantalla.
              setState(() {
                // Guarda el nuevo estado del sonido.
                sonido = valor;
              }); // Finaliza setState.
            }, // Finaliza onChanged.
            // Establece el color activo del interruptor.
            activeThumbColor: verdeConfiguracionOscuro,
            // Cambia el color del texto según el modo seleccionado.
            tileColor: modoOscuro ? const Color(0xFF303030) : Colors.white,
          ), // Finaliza SwitchListTile.
        ], // Finaliza children.
      ), // Finaliza ListView.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza _ConfiguracionScreenState.
