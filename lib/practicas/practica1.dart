import 'package:flutter/material.dart'; 
// Importa el paquete principal de Flutter para usar widgets y temas

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer (o back button)


// 📌 Widget de la práctica 1 que mantiene estado
class Practica1 extends StatefulWidget { 
  const Practica1({super.key}); 
  // Constructor constante que permite optimización y uso de clave

  @override
  State<Practica1> createState() => _Practica1State(); 
  // Crea el estado mutable asociado a este widget
}


// 📌 Clase privada que maneja el estado de Practica1
class _Practica1State extends State<Practica1> {
  bool _mostrar = false; 
  // Variable de estado que controla si se muestran los elementos de la lista

  @override
  Widget build(BuildContext context) {
    // Método que construye la UI de la práctica
    return AppShell(
      title: 'Práctica 1', 
      // Título que se muestra en AppBar
      showBack: true, 
      // Habilita el botón de regresar en lugar del drawer
      body: Padding(
        padding: const EdgeInsets.all(16), 
        // Espaciado interno de 16 en todos los lados
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: Icon(_mostrar ? Icons.visibility_off : Icons.visibility), 
              // Cambia el ícono según el estado de _mostrar
              label: Text(_mostrar ? 'Ocultar' : 'Mostrar'), 
              // Cambia el texto según el estado de _mostrar
              onPressed: () => setState(() => _mostrar = !_mostrar), 
              // Cambia el estado al presionar el botón y refresca la UI
            ),
            const SizedBox(height: 16), 
            // Espacio vertical de 16 entre botón y lista
            if (_mostrar) 
              // Condición: solo muestra la lista si _mostrar es true
              Expanded(
                child: ListView.separated(
                  itemCount: 10, 
                  // Número de elementos en la lista
                  separatorBuilder: (_, __) => const Divider(height: 8), 
                  // Separador entre elementos con altura 8
                  itemBuilder: (context, i) => Text(
                    'Hola Mundo ${i + 1}', 
                    // Texto que se muestra en cada elemento de la lista
                    style: const TextStyle(fontSize: 22), 
                    // Tamaño de fuente de cada elemento
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
