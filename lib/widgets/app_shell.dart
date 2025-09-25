import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import 'app_drawer.dart'; 
// Importa el Drawer personalizado del proyecto

// 📌 Widget base que encapsula AppBar, Drawer y contenido (layout general)
class AppShell extends StatelessWidget {
  final String title; 
  // Título que se mostrará en el AppBar
  final Widget body; 
  // Contenido principal de la pantalla
  final bool showBack; 
  // Determina si se muestra la flecha de regreso

  const AppShell({
    super.key,
    required this.title,
    required this.body,
    this.showBack = false, 
    // Por defecto no muestra la flecha de regreso
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // AppBar que puede incluir flecha de regreso
        leading: showBack
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context), 
                // Navega a la pantalla anterior
              )
            : null, 
            // Si showBack es false, no se muestra ningún icono
        title: Text(title), 
        // Título del AppBar
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu), 
              // Icono de menú (hamburguesa)
              onPressed: () => Scaffold.of(context).openDrawer(), 
              // Abre el Drawer
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(), 
      // Drawer siempre presente, permite navegar entre secciones
      body: SafeArea(child: body), 
      // Contenido principal, protegido por SafeArea
    );
  }
}
