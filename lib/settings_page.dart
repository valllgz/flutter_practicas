import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import 'package:provider/provider.dart'; 
// Importa Provider para escuchar cambios de ThemeProvider

import 'widgets/theme_provider.dart'; 
// Proveedor para manejo de tema claro/oscuro

// 📌 Página de ajustes de la aplicación
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context); 
    // Obtiene la instancia de ThemeProvider del contexto

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajustes"), 
        // Título del AppBar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), 
          // Icono de flecha de regreso
          onPressed: () => Navigator.pop(context), 
          // Vuelve a la pantalla anterior
        ),
      ),
      body: ListView(
        // Lista scrollable de opciones
        children: [
          // --- Opción: Modo oscuro ---
          SwitchListTile(
            title: const Text("Modo oscuro"), 
            // Texto principal
            secondary: Icon(
              themeProvider.isDarkMode
                  ? Icons.dark_mode_rounded
                  : Icons.light_mode_rounded, 
              // Icono dinámico según tema
              color: themeProvider.isDarkMode ? Colors.amber : Colors.blue, 
            ),
            value: themeProvider.isDarkMode, 
            // Estado del switch
            onChanged: (value) {
              themeProvider.toggleTheme(value); 
              // Cambia el tema y notifica a la app
            },
          ),
          const Divider(), 
          // Línea divisoria

          // --- Información de la app ---
          const ListTile(
            leading: Icon(Icons.info_outline), 
            // Icono informativo
            title: Text("Versión"), 
            subtitle: Text("1.0.0"), 
            // Subtítulo con versión de la app
          ),
          const ListTile(
            leading: Icon(Icons.person_outline), 
            title: Text("Autor"), 
            subtitle: Text("Valeria Rochelin"), 
            // Subtítulo con autor de la app
          ),
        ],
      ),
    );
  }
}
