import 'package:flutter/material.dart'; 
// Importa el paquete principal de Flutter para widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer o back button

// 📌 Widget principal de la práctica 2
class Practica2 extends StatefulWidget {
  const Practica2({super.key}); 
  // Constructor constante para optimización y uso de clave

  @override
  State<Practica2> createState() => _Practica2State(); 
  // Crea el estado mutable asociado a este widget
}

// 📌 Clase privada que maneja el estado de Practica2
class _Practica2State extends State<Practica2> {
  final List<String> _items = <String>[]; 
  // Lista que almacenará los elementos agregados dinámicamente

  // 🔹 Método para agregar un nuevo elemento a la lista
  void _agregar() {
    setState(() {
      _items.add('Hola Mundo ${_items.length + 1}'); 
      // Agrega "Hola Mundo" con número incremental
    });
  }

  // 🔹 Método para limpiar la lista
  void _limpiar() {
    setState(() => _items.clear()); 
    // Vacía la lista y actualiza la UI
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal de la práctica
    return AppShell(
      title: 'Práctica 2', 
      // Título que se muestra en AppBar
      showBack: true, 
      // Habilita botón de regresar en lugar del drawer
      body: Stack(
        // Permite posicionar elementos sobre otros (lista + botones flotantes)
        children: [
          _items.isEmpty
              ? const Center(
                  child: Text(
                    'Toca + para agregar “Hola Mundo”.',
                    style: TextStyle(fontSize: 18), 
                    // Tamaño de fuente
                    textAlign: TextAlign.center, 
                    // Centra el texto
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16), 
                  // Espaciado interno de la lista
                  itemCount: _items.length, 
                  // Número de elementos a mostrar
                  separatorBuilder: (_, __) => const Divider(height: 12), 
                  // Separador entre elementos
                  itemBuilder: (_, i) => Text(
                    _items[i], 
                    // Texto de cada elemento de la lista
                    style: const TextStyle(fontSize: 22), 
                    // Tamaño de fuente
                  ),
                ),
          Positioned(
            right: 16, 
            bottom: 16, 
            // Posiciona los botones flotantes en esquina inferior derecha
            child: Column(
              children: [
                FloatingActionButton(
                  onPressed: _agregar, 
                  // Llama al método para agregar elemento
                  tooltip: 'Agregar Hola Mundo', 
                  // Texto que aparece al mantener presionado el botón
                  child: const Icon(Icons.add), 
                  // Icono de "+"
                ),
                const SizedBox(height: 12), 
                // Espaciado entre los dos botones
                FloatingActionButton.extended(
                  onPressed: _items.isEmpty ? null : _limpiar, 
                  // Si la lista está vacía, el botón se desactiva; si no, limpia
                  label: const Text('Limpiar'), 
                  // Texto del botón
                  icon: const Icon(Icons.delete_outline), 
                  // Icono del botón
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
