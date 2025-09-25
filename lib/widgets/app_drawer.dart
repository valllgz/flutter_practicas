import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import '../hub.dart';                 
// Página de inicio del hub
import '../practicas/index.dart';     
// Página índice de prácticas
import '../proyecto/proyecto_home.dart'; 
// Página del proyecto final
import '../settings_page.dart';       
// Página de ajustes y acerca de

// 📌 Widget del Drawer principal
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero, 
        // Sin padding superior por defecto
        children: [
          // ✅ Encabezado con estilo de gradiente
          const DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)], 
                // Degradado de color morado
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white, 
                  // Fondo blanco del avatar
                  child: Icon(
                    Icons.menu_book,
                    size: 40,
                    color: Colors.deepPurple, 
                    // Icono morado dentro del avatar
                  ),
                ),
                SizedBox(height: 10), 
                // Espaciado entre avatar y texto
                Text(
                  "Hub Principal",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Accede a las secciones",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // 🔹 Opción: Inicio
          ListTile(
            leading: const Icon(Icons.home, color: Colors.deepPurple),
            title: const Text("Inicio"),
            onTap: () {
              Navigator.pop(context); 
              // Cierra el Drawer
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HubPage()), 
                // Navega a HubPage reemplazando la actual
              );
            },
          ),

          // 🔹 Opción: Índice de prácticas
          ListTile(
            leading: const Icon(Icons.list_alt, color: Colors.deepPurple),
            title: const Text("Índice de Prácticas"),
            onTap: () {
              Navigator.pop(context); 
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Index()), 
                // Navega al índice de prácticas
              );
            },
          ),

          // 🔹 Opción: Proyecto
          ListTile(
            leading: const Icon(Icons.apps, color: Colors.deepPurple),
            title: const Text("Proyecto (Kit Offline)"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const ProyectoHome()), 
                // Navega a la página del proyecto
              );
            },
          ),

          // 🔹 Opción: Ajustes / Acerca de
          ListTile(
            leading: const Icon(Icons.settings, color: Colors.deepPurple),
            title: const Text("Ajustes / Acerca de"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const SettingsPage()), 
                // Navega a la página de ajustes
              );
            },
          ),
        ],
      ),
    );
  }
}
