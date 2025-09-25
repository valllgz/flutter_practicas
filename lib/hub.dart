import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import 'widgets/app_shell.dart'; 
// Layout base que incluye AppBar, Drawer y SafeArea

import 'practicas/index.dart'; 
// Página índice de prácticas
import 'proyecto/proyecto_home.dart'; 
// Página del proyecto final
import 'settings_page.dart'; 
// Página de ajustes

// 📌 Widget principal del hub/menu principal
class HubPage extends StatelessWidget {
  const HubPage({super.key});

  // 🔹 Método privado para construir una tarjeta que navega a otra página
  Widget _buildCard(BuildContext context, IconData icon, String title, Widget page) {
    return InkWell(
      // Detecta taps sobre la tarjeta
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AppShell(
              title: title, 
              // Título del AppBar en la página destino
              showBack: true, 
              // Habilita flecha de regreso
              body: page, 
              // Contenido de la página
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20), 
      // Bordes redondeados del efecto de tap
      child: Card(
        elevation: 6, 
        // Sombra para dar profundidad
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), 
        // Bordes redondeados del Card
        margin: const EdgeInsets.symmetric(vertical: 16, horizontal: 24), 
        // Márgenes externos del Card
        child: Container(
          padding: const EdgeInsets.all(28), 
          // Espaciado interno del contenido
          child: Column(
            mainAxisSize: MainAxisSize.min, 
            // Ajusta la columna al tamaño mínimo
            children: [
              // Avatar con icono representativo
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.deepPurple.shade100, 
                child: Icon(icon, size: 48, color: const Color.fromARGB(255, 132, 103, 182)),
              ),
              const SizedBox(height: 16), 
              // Espacio entre icono y texto
              Text(
                title, 
                // Título de la tarjeta
                style: const TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal del hub
    return AppShell(
      title: "HubPage", 
      // Título del AppBar
      body: ListView(
        // Lista scrollable de tarjetas
        children: [
          const SizedBox(height: 40), 
          // Espaciado superior
          _buildCard(context, Icons.list_alt, "Prácticas", const Index()), 
          // Tarjeta para Índice de Prácticas
          _buildCard(context, Icons.apps, "Proyecto", const ProyectoHome()), 
          // Tarjeta para Proyecto
          _buildCard(context, Icons.settings, "Ajustes", const SettingsPage()), 
          // Tarjeta para Ajustes
          const SizedBox(height: 20), 
          // Espaciado inferior
        ],
      ),
    );
  }
}
