import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

/// Widget contenedor que incluye un Drawer lateral
class Shell extends StatelessWidget {
  final Widget child; 
  // Contenido principal que se renderiza dentro del Scaffold
  const Shell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AppHub")), 
      // AppBar con título fijo "AppHub"
      drawer: Drawer(
        // Drawer lateral con opciones de navegación
        child: ListView(
          children: [
            // Encabezado del Drawer
            const DrawerHeader(
              decoration: BoxDecoration(color: Color.fromARGB(255, 178, 160, 216)), 
              // Fondo morado claro
              child: Text("Menú", style: TextStyle(color: Colors.white, fontSize: 18)), 
              // Texto del encabezado
            ),
            // --- Opción: Inicio ---
            ListTile(
              leading: const Icon(Icons.home), 
              // Icono de inicio
              title: const Text("Inicio"), 
              // Texto de la opción
              onTap: () => Navigator.pushReplacementNamed(context, "/"), 
              // Navega a la ruta "/" reemplazando la actual
            ),
            // --- Opción: Prácticas ---
            ListTile(
              leading: const Icon(Icons.list), 
              title: const Text("Prácticas"),
              onTap: () => Navigator.pushReplacementNamed(context, "/practicas"),
            ),
            // --- Opción: Proyecto Kit Offline ---
            ListTile(
              leading: const Icon(Icons.work), 
              title: const Text("Proyecto Kit Offline"),
              onTap: () => Navigator.pushReplacementNamed(context, "/proyecto"),
            ),
            // --- Opción: Ajustes ---
            ListTile(
              leading: const Icon(Icons.settings), 
              title: const Text("Ajustes"),
              onTap: () => Navigator.pushReplacementNamed(context, "/ajustes"),
            ),
          ],
        ),
      ),
      body: child, 
      // Renderiza el contenido que se pasa desde el main o la página actual
    );
  }
}
