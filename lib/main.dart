import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import 'package:provider/provider.dart'; 
// Importa Provider para manejar estado de ThemeProvider

import 'hub.dart'; 
// Página principal de la aplicación (Hub)

import 'widgets/theme_provider.dart'; 
// Proveedor de tema (claro/oscuro)

// 🔹 Punto de entrada de la aplicación
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(), 
      // Crea una instancia de ThemeProvider y la expone a toda la app
      child: const MyApp(),
    ),
  );
}

// 📌 Widget principal de la app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context); 
    // Obtiene el ThemeProvider del contexto

    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      // Quita el banner rojo de "DEBUG"
      title: 'Proyecto Final', 
      // Título de la aplicación
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light, 
      // Determina si usar tema claro u oscuro
      theme: ThemeData(
        primarySwatch: Colors.deepPurple, 
        // Color principal de la app
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), 
        // Color de fondo de los Scaffold
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple, 
          foregroundColor: Colors.white, 
          elevation: 4, 
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple, 
          foregroundColor: Colors.white, 
          // Mantiene AppBar consistente en modo oscuro
        ),
      ),
      home: const HubPage(), 
      // ✅ Pantalla inicial de la app
    );
  }
}
