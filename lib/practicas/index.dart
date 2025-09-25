import 'package:flutter/material.dart'; 
// Importa el paquete principal de Flutter para usar widgets, temas y funcionalidades de UI

import 'practica1.dart'; // Archivo que contiene la práctica 1
import 'practica2.dart'; // Archivo que contiene la práctica 2
import 'practica4.dart'; // Archivo que contiene la práctica 4
import 'practica5.dart'; // Archivo que contiene la práctica 5 (versión juego)
import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer para toda la pantalla

// 📌 Widget principal de la pantalla de índice
class Index extends StatelessWidget { 
  const Index({super.key}); 
  // Constructor constante que permite optimización y uso de clave de Flutter

  // 🔹 Método privado para construir una tarjeta (Card) reutilizable
  // Recibe: contexto, icono representativo, título y página destino
  Widget _buildCard(BuildContext context, IconData icon, String title, Widget page) {
    return InkWell(
      // Permite que la tarjeta sea presionable con efecto visual
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page), 
        // Navega hacia la página indicada al presionar la tarjeta
      ),
      child: Card(
        elevation: 6, // Sombra de la tarjeta
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), 
        // Bordes redondeados
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), 
        // Márgenes alrededor de la tarjeta
        child: Container(
          padding: const EdgeInsets.all(24), 
          // Espaciado interno
          height: 110, // Altura fija de la tarjeta
          child: Row(
            children: [
              CircleAvatar(
                radius: 34, // Tamaño del avatar circular
                backgroundColor: Colors.deepPurple.shade100, 
                // Color de fondo del avatar
                child: Icon(icon, size: 38, color: const Color.fromRGBO(132, 113, 164, 1)), 
                // Icono representativo con tamaño y color
              ),
              const SizedBox(width: 20), 
              // Espaciado entre avatar y texto
              Expanded(
                child: Text(
                  title, 
                  // Título que se muestra en la tarjeta
                  style: const TextStyle(
                    fontSize: 22, // Tamaño de la fuente
                    fontWeight: FontWeight.bold, // Fuente en negrita
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey), 
              // Icono de flecha indicando navegación
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Método que construye la UI principal de la pantalla
    return AppShell(
      title: "Índice de Prácticas", 
      // Título que se muestra en AppBar dentro de AppShell
      body: ListView(
        // Lista scrollable que contiene todas las tarjetas
        children: [
          _buildCard(context, Icons.looks_one, "Práctica 1", const Practica1()), 
          // Tarjeta para la práctica 1
          _buildCard(context, Icons.looks_two, "Práctica 2", const Practica2()), 
          // Tarjeta para la práctica 2
          _buildCard(context, Icons.looks_4, "Práctica 4", const Practica4()), 
          // Tarjeta para la práctica 4
          _buildCard(context, Icons.sports_esports, "Práctica 5 — Juego", const Practica5Home()), 
          // Tarjeta para la práctica 5, versión juego
        ],
      ),
    );
  }
}
