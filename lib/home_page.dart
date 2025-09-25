import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

// 📌 Widget principal de la página de inicio
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")), 
      // AppBar con título
      body: Padding(
        padding: const EdgeInsets.all(24.0), 
        // Espaciado interno de la pantalla
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          // Centra verticalmente los botones
          children: [
            // Botón para ir a Prácticas
            _buildMenuButton(
              context,
              icon: Icons.book,
              text: "Prácticas",
              route: "/practicas",
            ),
            const SizedBox(height: 20), 
            // Espaciado entre botones
            // Botón para ir al Proyecto
            _buildMenuButton(
              context,
              icon: Icons.folder,
              text: "Proyecto",
              route: "/proyecto",
            ),
            const SizedBox(height: 20),
            // Botón para ir a Ajustes
            _buildMenuButton(
              context,
              icon: Icons.settings,
              text: "Ajustes",
              route: "/ajustes",
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Método privado para crear botones de menú reutilizables
  Widget _buildMenuButton(BuildContext context,
      {required IconData icon, required String text, required String route}) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 60), 
        // Botón ocupa todo el ancho
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
        // Bordes redondeados
        backgroundColor: Colors.deepPurple.shade100, 
        foregroundColor: Colors.deepPurple.shade900, 
        // Colores del botón
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600), 
        // Texto del botón
      ),
      icon: Icon(icon, size: 28), 
      // Icono del botón
      label: Text(text), 
      // Texto del botón
      onPressed: () => Navigator.pushNamed(context, route), 
      // Navega a la ruta especificada
    );
  }
}
