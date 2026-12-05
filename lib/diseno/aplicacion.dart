// Importa los componentes visuales necesarios de Flutter.
import 'package:flutter/material.dart';
// Importa la pantalla Inicio.
import 'inicio.dart';
// Importa la pantalla Perfil.
import 'perfil.dart';
// Importa la pantalla Configuración.
import 'configuracion.dart';
// Importa Login para regresar a esa pantalla al cerrar la sesión.
import 'login.dart';

// Define el color verde claro del menú.
const Color verdeMenu = Color(0xFFB7E4C7);
// Define el color verde oscuro de los íconos del menú.
const Color verdeMenuOscuro = Color(0xFF267448);

// Crea la pantalla principal de la aplicación.
class Aplicacion extends StatelessWidget {
  // Declara el nombre del usuario recibido desde Login.
  final String usuario;

  // Define el constructor que exige recibir el nombre del usuario.
  const Aplicacion({super.key, required this.usuario});

  // Muestra el cuadro de diálogo para confirmar el cierre de sesión.
  Future<void> confirmarCierreSesion(BuildContext context) async {
    // Espera la respuesta que el usuario seleccione en el diálogo.
    final bool? deseaSalir = await showDialog<bool>(
      // Utiliza el contexto de la pantalla principal.
      context: context,
      // Impide cerrar el diálogo tocando fuera de él.
      barrierDismissible: false,
      // Construye el cuadro de confirmación.
      builder: (dialogContext) {
        // Retorna el AlertDialog solicitado en la tarea.
        return AlertDialog(
          // Muestra el título del cuadro de diálogo.
          title: const Text('Cerrar sesión'),
          // Muestra la pregunta de confirmación.
          content: const Text('¿Deseas cerrar la sesión?'),
          // Organiza los botones de respuesta.
          actions: [
            // Crea el botón para cancelar la operación.
            TextButton(
              // Cierra el diálogo y devuelve false.
              onPressed: () => Navigator.pop(dialogContext, false),
              // Muestra el texto del botón Cancelar.
              child: const Text('Cancelar'),
            ), // Finaliza TextButton.
            // Crea el botón para confirmar la salida.
            TextButton(
              // Cierra el diálogo y devuelve true.
              onPressed: () => Navigator.pop(dialogContext, true),
              // Muestra el texto del botón Salir.
              child: const Text('Salir'),
            ), // Finaliza TextButton.
          ], // Finaliza actions.
        ); // Finaliza AlertDialog.
      }, // Finaliza builder.
    ); // Finaliza showDialog.
    // Comprueba si el usuario confirmó el cierre de sesión.
    if (deseaSalir == true) {
      // Elimina todas las pantallas anteriores y regresa al Login.
      Navigator.of(context).pushAndRemoveUntil(
        // Construye una nueva ruta hacia la pantalla Login.
        MaterialPageRoute(builder: (context) => const Login()),
        // Devuelve false para eliminar todas las rutas anteriores.
        (route) => false,
      ); // Finaliza pushAndRemoveUntil.
    } // Finaliza la condición de cierre de sesión.
  } // Finaliza confirmarCierreSesion.

  // Construye la interfaz principal de la aplicación.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual principal.
    return Scaffold(
      // Establece el fondo blanco.
      backgroundColor: Colors.white,
      // Crea la barra superior de la aplicación.
      appBar: AppBar(
        // Muestra el título de la pantalla.
        title: const Text('Aplicación'),
        // Establece el fondo verde claro.
        backgroundColor: verdeMenu,
        // Define el color de los elementos de la barra.
        foregroundColor: Colors.black87,
        // Elimina la sombra de la barra.
        elevation: 0,
      ), // Finaliza AppBar.
      // Crea el menú lateral Drawer.
      drawer: Drawer(
        // Establece el fondo blanco del menú.
        backgroundColor: Colors.white,
        // Organiza las opciones del menú verticalmente.
        child: ListView(
          // Elimina el espacio superior predeterminado.
          padding: EdgeInsets.zero,
          // Contiene el encabezado y las cuatro opciones.
          children: [
            // Crea la parte superior del menú lateral.
            DrawerHeader(
              // Establece el fondo verde claro del encabezado.
              decoration: const BoxDecoration(color: verdeMenu),
              // Organiza el ícono y el nombre del usuario.
              child: Column(
                // Alinea el contenido hacia la izquierda.
                crossAxisAlignment: CrossAxisAlignment.start,
                // Centra los elementos verticalmente.
                mainAxisAlignment: MainAxisAlignment.center,
                // Contiene los elementos del encabezado.
                children: [
                  // Muestra un círculo con el ícono del usuario.
                  const CircleAvatar(
                    // Establece el fondo blanco del círculo.
                    backgroundColor: Colors.white,
                    // Define el tamaño del círculo.
                    radius: 24,
                    // Muestra el ícono de persona.
                    child: Icon(
                      // Selecciona el ícono de usuario.
                      Icons.person,
                      // Establece el color verde oscuro.
                      color: verdeMenuOscuro,
                    ), // Finaliza Icon.
                  ), // Finaliza CircleAvatar.
                  // Agrega espacio debajo del ícono.
                  const SizedBox(height: 10),
                  // Muestra el nombre recibido desde Login.
                  Text(
                    // Presenta el nombre del usuario.
                    usuario,
                    // Configura la apariencia del nombre.
                    style: const TextStyle(
                      // Establece el color del texto.
                      color: Colors.black87,
                      // Coloca el nombre en negrita.
                      fontWeight: FontWeight.bold,
                      // Define el tamaño de letra.
                      fontSize: 16,
                    ), // Finaliza TextStyle.
                  ), // Finaliza Text.
                ], // Finaliza children.
              ), // Finaliza Column.
            ), // Finaliza DrawerHeader.
            // Crea la opción Inicio del menú.
            ListTile(
              // Muestra el ícono de casa.
              leading: const Icon(
                // Selecciona el ícono de inicio.
                Icons.home_outlined,
                // Establece el color verde oscuro.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Inicio'),
              // Ejecuta la navegación al seleccionar Inicio.
              onTap: () {
                // Cierra primero el menú lateral.
                Navigator.pop(context);
                // Abre la pantalla Inicio.
                Navigator.push(
                  // Utiliza el contexto de la aplicación.
                  context,
                  // Crea la ruta hacia InicioScreen.
                  MaterialPageRoute(
                    // Construye la pantalla de Inicio.
                    builder: (context) => const InicioScreen(),
                  ), // Finaliza MaterialPageRoute.
                ); // Finaliza Navigator.push.
              }, // Finaliza onTap.
            ), // Finaliza ListTile.
            // Crea la opción Perfil del menú.
            ListTile(
              // Muestra el ícono de usuario.
              leading: const Icon(
                // Selecciona el ícono de perfil.
                Icons.person_outline,
                // Establece el color verde oscuro.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Perfil'),
              // Ejecuta la navegación al seleccionar Perfil.
              onTap: () {
                // Cierra primero el menú lateral.
                Navigator.pop(context);
                // Abre la pantalla Perfil.
                Navigator.push(
                  // Utiliza el contexto de la aplicación.
                  context,
                  // Crea la ruta hacia PerfilScreen.
                  MaterialPageRoute(
                    // Construye PerfilScreen y le envía el usuario.
                    builder: (context) => PerfilScreen(usuario: usuario),
                  ), // Finaliza MaterialPageRoute.
                ); // Finaliza Navigator.push.
              }, // Finaliza onTap.
            ), // Finaliza ListTile.
            // Crea la opción Configuración del menú.
            ListTile(
              // Muestra el ícono de configuración.
              leading: const Icon(
                // Selecciona el ícono de ajustes.
                Icons.settings_outlined,
                // Establece el color verde oscuro.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Configuración'),
              // Ejecuta la navegación al seleccionar Configuración.
              onTap: () {
                // Cierra primero el menú lateral.
                Navigator.pop(context);
                // Abre la pantalla Configuración.
                Navigator.push(
                  // Utiliza el contexto de la aplicación.
                  context,
                  // Crea la ruta hacia ConfiguracionScreen.
                  MaterialPageRoute(
                    // Construye la pantalla de configuración.
                    builder: (context) => const ConfiguracionScreen(),
                  ), // Finaliza MaterialPageRoute.
                ); // Finaliza Navigator.push.
              }, // Finaliza onTap.
            ), // Finaliza ListTile.
            // Crea la opción Cerrar sesión del menú.
            ListTile(
              // Muestra el ícono de salida.
              leading: const Icon(
                // Selecciona el ícono para cerrar sesión.
                Icons.logout,
                // Establece el color verde oscuro.
                color: verdeMenuOscuro,
              ), // Finaliza Icon.
              // Muestra el nombre de la opción.
              title: const Text('Cerrar sesión'),
              // Ejecuta la confirmación antes de salir.
              onTap: () {
                // Cierra el menú lateral antes de mostrar el diálogo.
                Navigator.pop(context);
                // Abre el cuadro de confirmación de cierre de sesión.
                confirmarCierreSesion(context);
              }, // Finaliza onTap.
            ), // Finaliza ListTile.
          ], // Finaliza children.
        ), // Finaliza ListView.
      ), // Finaliza Drawer.
      // Define el contenido central de la pantalla principal.
      body: Center(
        // Organiza el ícono y el mensaje verticalmente.
        child: Column(
          // Centra los elementos verticalmente.
          mainAxisAlignment: MainAxisAlignment.center,
          // Contiene los elementos del centro de la pantalla.
          children: [
            // Muestra el ícono principal de la aplicación.
            const Icon(
              // Selecciona el ícono de tablero.
              Icons.dashboard_outlined,
              // Define el tamaño del ícono.
              size: 55,
              // Establece el color verde oscuro.
              color: verdeMenuOscuro,
            ), // Finaliza Icon.
            // Agrega espacio debajo del ícono.
            const SizedBox(height: 15),
            // Muestra el mensaje de bienvenida.
            Text(
              // Incluye el nombre de la persona que inició sesión.
              'Bienvenido, $usuario',
              // Configura el estilo del mensaje.
              style: const TextStyle(
                // Define el tamaño del texto.
                fontSize: 17,
                // Establece el color del texto.
                color: Colors.black87,
              ), // Finaliza TextStyle.
            ), // Finaliza Text.
          ], // Finaliza children.
        ), // Finaliza Column.
      ), // Finaliza Center.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza Aplicacion.
