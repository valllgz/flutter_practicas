import 'dart:math'; 
// Importa la librería para generar números aleatorios

import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer/back button

// 📌 Widget principal del juego Par o Impar
class ParImparPage extends StatefulWidget {
  const ParImparPage({super.key});

  @override
  State<ParImparPage> createState() => _ParImparPageState();
}

// 📌 Clase privada que maneja el estado del juego
class _ParImparPageState extends State<ParImparPage> {
  String _eleccion = "Par"; 
  // Opción seleccionada por el usuario: Par o Impar
  int _puntosUsuario = 0; 
  int _puntosCPU = 0; 
  // Marcadores de usuario y CPU

  // 🔹 Método para jugar una ronda
  void _jugar(int numeroUsuario) {
    final numeroCPU = Random().nextInt(6); 
    // Número aleatorio del CPU (0–5)
    final suma = numeroUsuario + numeroCPU; 
    // Suma de los números
    final esPar = suma % 2 == 0; 
    // Verifica si la suma es par
    final usuarioGana = (_eleccion == "Par" && esPar) || (_eleccion == "Impar" && !esPar); 
    // Determina si el usuario gana

    setState(() {
      if (usuarioGana) {
        _puntosUsuario++; 
      } else {
        _puntosCPU++; 
      }
    });

    // Mostrar resultado con SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: Row(
          children: [
            Icon(
              usuarioGana ? Icons.emoji_events : Icons.computer, 
              color: usuarioGana ? Colors.green : Colors.red, 
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "Usuario eligió $_eleccion y $numeroUsuario | CPU eligió $numeroCPU → "
                "Suma = $suma → ${usuarioGana ? "¡Usuario gana!" : "CPU gana!"}",
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Método para reiniciar marcador
  void _reiniciar() {
    setState(() {
      _puntosUsuario = 0;
      _puntosCPU = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal del juego
    return AppShell(
      title: "Juego Par o Impar", 
      // Título del AppBar
      showBack: true, 
      // Botón de regreso habilitado
      body: Padding(
        padding: const EdgeInsets.all(20), 
        // Espaciado interno
        child: Column(
          children: [
            // Card con marcador de usuario y CPU
            Card(
              elevation: 6, 
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    // Marcador Usuario
                    Column(
                      children: [
                        const Icon(Icons.person, color: Colors.blue, size: 32),
                        const SizedBox(height: 6),
                        const Text("Usuario", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("$_puntosUsuario", style: const TextStyle(fontSize: 22, color: Colors.blue)),
                      ],
                    ),
                    // Marcador CPU
                    Column(
                      children: [
                        const Icon(Icons.computer, color: Colors.red, size: 32),
                        const SizedBox(height: 6),
                        const Text("CPU", style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("$_puntosCPU", style: const TextStyle(fontSize: 22, color: Colors.red)),
                      ],
                    ),
                    // Botón reiniciar
                    OutlinedButton.icon(
                      onPressed: _reiniciar, 
                      icon: const Icon(Icons.refresh),
                      label: const Text("Reiniciar"),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Elección Par o Impar
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: "Par", label: Text("Par")),
                ButtonSegment(value: "Impar", label: Text("Impar")),
              ],
              selected: {_eleccion}, 
              // Segmento seleccionado
              onSelectionChanged: (value) {
                setState(() {
                  _eleccion = value.first; 
                  // Actualiza elección del usuario
                });
              },
            ),

            const SizedBox(height: 30),

            // Texto guía para elegir número
            const Text(
              "Elige un número (0–5):",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Botones para elegir número del usuario
            Wrap(
              spacing: 10, 
              children: List.generate(6, (i) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  ),
                  onPressed: () => _jugar(i), 
                  // Juega la ronda con número seleccionado
                  child: Text(
                    "$i", 
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
