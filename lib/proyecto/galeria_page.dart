import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer/back button

// 📌 Widget de la página de galería
class GaleriaPage extends StatelessWidget {
  const GaleriaPage({super.key}); 
  // Constructor constante para optimización y uso de clave

  @override
  Widget build(BuildContext context) {
    // Lista de imágenes locales con su ruta y título
    final List<Map<String, String>> imagenes = [
      {"ruta": "assets/images/descarga.jpg", "titulo": "Descarga"},
      {"ruta": "assets/images/Nsqk.jpg", "titulo": "Nsqk"},
      {"ruta": "assets/images/Pink.jpg", "titulo": "Pink"},
      {"ruta": "assets/images/Porsche.jpg", "titulo": "Porsche"},
    ];

    return AppShell(
      title: "Galería local", 
      // Título del AppBar
      showBack: true, 
      // Muestra flecha de regreso
      body: GridView.builder(
        padding: const EdgeInsets.all(10), 
        // Espaciado interno del grid
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          // Número de columnas en la cuadrícula
          crossAxisSpacing: 10, 
          // Espaciado horizontal entre items
          mainAxisSpacing: 10, 
          // Espaciado vertical entre items
        ),
        itemCount: imagenes.length, 
        // Número de items en el grid
        itemBuilder: (context, index) {
          final img = imagenes[index]; 
          // Imagen y título de la posición actual
          return GestureDetector(
            // Detecta taps en la imagen
            onTap: () {
              // Mostrar SnackBar con icono y acción
              final snackBar = SnackBar(
                duration: const Duration(seconds: 3), 
                // Duración del SnackBar
                content: Row(
                  children: [
                    const Icon(Icons.image, color: Colors.white), 
                    // Icono del SnackBar
                    const SizedBox(width: 10), 
                    Expanded(
                      child: Text("Mostrando imagen: ${img["titulo"]}"), 
                      // Mensaje con el título de la imagen
                    ),
                  ],
                ),
                action: SnackBarAction(
                  label: "Cerrar", 
                  onPressed: () {
                    Navigator.of(context, rootNavigator: true).pop(); 
                    // Cierra el SnackBar al presionar
                  },
                ),
              );

              ScaffoldMessenger.of(context).showSnackBar(snackBar); 
              // Muestra el SnackBar

              // Mostrar Dialog con la imagen ampliada
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(img["titulo"]!), 
                  // Título del AlertDialog con el nombre de la imagen
                  content: Image.asset(img["ruta"]!, fit: BoxFit.cover), 
                  // Imagen ampliada
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context), 
                      // Cierra el dialog
                      child: const Text("Cerrar"),
                    ),
                  ],
                ),
              );
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12), 
              // Bordes redondeados de la imagen
              child: Image.asset(
                img["ruta"]!, 
                // Ruta de la imagen
                fit: BoxFit.cover, 
                // Ajusta la imagen para cubrir el espacio
              ),
            ),
          );
        },
      ),
    );
  }
}
