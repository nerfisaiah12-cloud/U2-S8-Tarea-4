// Importa los componentes visuales necesarios de Flutter.
import 'package:flutter/material.dart';
// Importa la pantalla principal que se abre después del Login.
import 'aplicacion.dart';

// Define el color verde claro utilizado en el Login.
const Color verdeClaro = Color(0xFFB7E4C7);
// Define el color verde oscuro utilizado en los botones e íconos.
const Color verdeOscuro = Color(0xFF267448);

// Crea la pantalla de inicio de sesión.
class Login extends StatefulWidget {
  // Define el constructor de la pantalla.
  const Login({super.key});

  // Crea el estado que controla los campos del formulario.
  @override
  State<Login> createState() => _LoginState();
} // Finaliza Login.

// Define el estado de la pantalla de inicio de sesión.
class _LoginState extends State<Login> {
  // Crea el controlador del campo de usuario.
  final TextEditingController ctrlUsuario = TextEditingController();
  // Crea el controlador del campo de contraseña.
  final TextEditingController ctrlContrasena = TextEditingController();

  // Comprueba los datos ingresados por el usuario.
  void ingresar() {
    // Verifica que el usuario y la contraseña coincidan con los datos establecidos.
    if (ctrlUsuario.text.trim() == 'usuario' && ctrlContrasena.text == '1234') {
      // Abre la pantalla principal y conserva el nombre ingresado.
      Navigator.push(
        // Utiliza el contexto de la pantalla actual.
        context,
        // Construye la ruta hacia la pantalla principal.
        MaterialPageRoute(
          // Crea Aplicacion y le envía el nombre del usuario.
          builder: (context) => Aplicacion(usuario: ctrlUsuario.text.trim()),
        ), // Finaliza MaterialPageRoute.
      ); // Finaliza Navigator.push.
    } else {
      // Muestra un aviso cuando los datos ingresados no son correctos.
      ScaffoldMessenger.of(context).showSnackBar(
        // Configura el mensaje que aparecerá en la parte inferior.
        const SnackBar(
          // Escribe el texto del mensaje de error.
          content: Text('Usuario o contraseña incorrectos.'),
          // Establece el fondo rojo para identificar el error.
          backgroundColor: Colors.red,
        ), // Finaliza SnackBar.
      ); // Finaliza ScaffoldMessenger.
    } // Finaliza la condición de validación.
  } // Finaliza ingresar.

  // Libera los controladores cuando se destruye la pantalla.
  @override
  void dispose() {
    // Libera los recursos del campo de usuario.
    ctrlUsuario.dispose();
    // Libera los recursos del campo de contraseña.
    ctrlContrasena.dispose();
    // Ejecuta la limpieza correspondiente de la clase principal.
    super.dispose();
  } // Finaliza dispose.

  // Construye la interfaz del inicio de sesión.
  @override
  Widget build(BuildContext context) {
    // Retorna la estructura visual de la pantalla.
    return Scaffold(
      // Establece el fondo blanco.
      backgroundColor: Colors.white,
      // Crea la barra superior de la pantalla.
      appBar: AppBar(
        // Muestra el título Login.
        title: const Text('Login'),
        // Establece el color verde claro de la barra.
        backgroundColor: verdeClaro,
        // Define el color del título y de los íconos.
        foregroundColor: Colors.black87,
        // Elimina la sombra de la barra.
        elevation: 0,
      ), // Finaliza AppBar.
      // Centra el formulario en la pantalla.
      body: Center(
        // Permite desplazar el formulario si no existe suficiente espacio.
        child: SingleChildScrollView(
          // Agrega un margen interno alrededor del formulario.
          padding: const EdgeInsets.all(25),
          // Organiza los campos y el botón verticalmente.
          child: Column(
            // Hace que los controles ocupen el ancho disponible.
            crossAxisAlignment: CrossAxisAlignment.stretch,
            // Contiene los elementos del formulario.
            children: [
              // Crea el campo donde se escribe el usuario.
              TextField(
                // Conecta el campo con su controlador.
                controller: ctrlUsuario,
                // Configura la apariencia del campo.
                decoration: InputDecoration(
                  // Muestra una indicación dentro del campo.
                  hintText: 'Usuario',
                  // Define el borde del campo.
                  border: OutlineInputBorder(
                    // Redondea las esquinas del borde.
                    borderRadius: BorderRadius.circular(8),
                  ), // Finaliza OutlineInputBorder.
                  // Activa el color de fondo del campo.
                  filled: true,
                  // Establece un fondo gris muy claro.
                  fillColor: const Color(0xFFF7FAF7),
                ), // Finaliza InputDecoration.
              ), // Finaliza TextField.
              // Agrega separación entre los campos.
              const SizedBox(height: 16),
              // Crea el campo donde se escribe la contraseña.
              TextField(
                // Conecta el campo con su controlador.
                controller: ctrlContrasena,
                // Oculta los caracteres de la contraseña.
                obscureText: true,
                // Configura la apariencia del campo.
                decoration: InputDecoration(
                  // Muestra una indicación dentro del campo.
                  hintText: 'Contraseña',
                  // Define el borde del campo.
                  border: OutlineInputBorder(
                    // Redondea las esquinas del borde.
                    borderRadius: BorderRadius.circular(8),
                  ), // Finaliza OutlineInputBorder.
                  // Activa el color de fondo del campo.
                  filled: true,
                  // Establece un fondo gris muy claro.
                  fillColor: const Color(0xFFF7FAF7),
                ), // Finaliza InputDecoration.
              ), // Finaliza TextField.
              // Agrega espacio antes del botón.
              const SizedBox(height: 25),
              // Crea el botón para ingresar a la aplicación.
              ElevatedButton(
                // Ejecuta la validación cuando se presiona el botón.
                onPressed: ingresar,
                // Configura los colores y dimensiones del botón.
                style: ElevatedButton.styleFrom(
                  // Establece el fondo verde oscuro.
                  backgroundColor: verdeOscuro,
                  // Establece el texto en color blanco.
                  foregroundColor: Colors.white,
                  // Define el ancho disponible y la altura del botón.
                  minimumSize: const Size(double.infinity, 48),
                  // Configura la forma del botón.
                  shape: RoundedRectangleBorder(
                    // Redondea las esquinas del botón.
                    borderRadius: BorderRadius.circular(8),
                  ), // Finaliza RoundedRectangleBorder.
                ), // Finaliza ButtonStyle.
                // Define el texto que aparece dentro del botón.
                child: const Text(
                  // Escribe el nombre de la acción.
                  'INGRESAR',
                  // Coloca el texto en negrita.
                  style: TextStyle(fontWeight: FontWeight.bold),
                ), // Finaliza Text.
              ), // Finaliza ElevatedButton.
            ], // Finaliza children.
          ), // Finaliza Column.
        ), // Finaliza SingleChildScrollView.
      ), // Finaliza Center.
    ); // Finaliza Scaffold.
  } // Finaliza build.
} // Finaliza _LoginState.
