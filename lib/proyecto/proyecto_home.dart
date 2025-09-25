import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import 'galeria_page.dart'; 
import 'notas_page.dart'; 
import 'imc_page.dart'; 
import 'parimpar_page.dart'; 
// Importa las páginas del proyecto: Galería, Notas, IMC y Par/Impar

// 📌 Widget principal del home del proyecto
class ProyectoHome extends StatelessWidget {
  const ProyectoHome({super.key});

  // 🔹 Método privado para construir una tarjeta que navega a otra página
  Widget _buildCard(BuildContext context, IconData icon, String title, Widget page) {
    return InkWell(
      // Detecta taps sobre la tarjeta
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page), 
        // Navega a la página indicada
      ),
      child: Card(
        elevation: 6, 
        // Sombra para dar profundidad
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
        // Bordes redondeados
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), 
        // Márgenes externos
        child: Container(
          padding: const EdgeInsets.all(24), 
          // Espaciado interno
          height: 120, 
          // Altura fija de la tarjeta
          child: Row(
            children: [
              // Avatar con icono representativo
              CircleAvatar(
                radius: 36, 
                backgroundColor: Colors.deepPurple.shade100, 
                child: Icon(icon, size: 40, color: Colors.deepPurple),
              ),
              const SizedBox(width: 20), 
              // Espacio entre avatar y texto
              Expanded(
                child: Text(
                  title, 
                  // Título de la tarjeta
                  style: const TextStyle(
                    fontSize: 22, 
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey), 
              // Icono que indica navegación
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal del home
    return Scaffold(
      appBar: AppBar(title: const Text("Proyecto Final")), 
      // AppBar con título
      body: ListView(
        // Lista scrollable de tarjetas
        children: [
          _buildCard(context, Icons.photo_camera, "Galería", const GaleriaPage()), 
          // Tarjeta para Galería
          _buildCard(context, Icons.note_alt, "Notas", const NotasPage()), 
          // Tarjeta para Notas
          _buildCard(context, Icons.monitor_weight, "Calculadora IMC", const ImcPage()), 
          // Tarjeta para Calculadora IMC
          _buildCard(context, Icons.numbers, "Par o Impar", const ParImparPage()), 
          // Tarjeta para Par o Impar
        ],
      ),
    );
  }
}
