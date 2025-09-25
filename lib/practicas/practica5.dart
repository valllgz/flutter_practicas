import 'dart:math'; 
// Importa la librería para generar números aleatorios

import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer/back button

// 📌 Widget principal de la práctica 5 (home del juego)
class Practica5Home extends StatelessWidget {
  const Practica5Home({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Práctica 5 — Juego Piedra, Papel o Tijera', 
      // Título en AppBar
      showBack: true, 
      // Habilita botón de regresar
      body: const Padding(
        padding: EdgeInsets.all(16), 
        // Espaciado de 16 en todos los lados
        child: RpsGame(), 
        // Llama al widget principal del juego
      ),
    );
  }
}

/// --- Juego: Piedra, Papel o Tijera ---
// Enumeración de las posibles elecciones
enum RpsChoice { piedra, papel, tijera }

// Widget del juego con estado
class RpsGame extends StatefulWidget {
  const RpsGame({super.key});

  @override
  State<RpsGame> createState() => _RpsGameState();
}

class _RpsGameState extends State<RpsGame> {
  final _rand = Random(); 
  // Generador de números aleatorios para elección de CPU

  int _scoreUser = 0; 
  int _scoreCpu = 0; 
  // Marcadores de usuario y CPU

  RpsChoice? _user; 
  RpsChoice? _cpu; 
  String _resultado = 'Elige una opción para jugar'; 
  // Variables que almacenan elecciones y mensaje del resultado

  // 🔹 Método para jugar una ronda
  void _play(RpsChoice user) {
    final cpu = RpsChoice.values[_rand.nextInt(3)]; 
    // CPU elige aleatoriamente
    final res = _roundResult(user, cpu); 
    // Calcula resultado de la ronda

    setState(() {
      _user = user;
      _cpu = cpu;

      if (res > 0) {
        _scoreUser++; 
        _resultado = '¡Ganaste! 🎉';
      } else if (res < 0) {
        _scoreCpu++; 
        _resultado = 'Perdiste 😅';
      } else {
        _resultado = 'Empate 🤝';
      }
    });
  }

  // 🔹 Determina el resultado de la ronda: 1=usuario, -1=CPU, 0=empate
  int _roundResult(RpsChoice u, RpsChoice c) {
    if (u == c) return 0;
    if ((u == RpsChoice.piedra && c == RpsChoice.tijera) ||
        (u == RpsChoice.papel && c == RpsChoice.piedra) ||
        (u == RpsChoice.tijera && c == RpsChoice.papel)) {
      return 1;
    }
    return -1;
  }

  // 🔹 Reinicia el marcador y las elecciones
  void _reset() {
    setState(() {
      _scoreUser = 0;
      _scoreCpu = 0;
      _user = null;
      _cpu = null;
      _resultado = 'Elige una opción para jugar';
    });
  }

  // 🔹 Devuelve el icono asociado a cada elección
  IconData _iconFor(RpsChoice c) {
    switch (c) {
      case RpsChoice.piedra:
        return Icons.circle;
      case RpsChoice.papel:
        return Icons.description;
      case RpsChoice.tijera:
        return Icons.content_cut;
    }
  }

  // 🔹 Devuelve la etiqueta de cada elección
  String _labelFor(RpsChoice? c) {
    switch (c) {
      case RpsChoice.piedra:
        return 'Piedra';
      case RpsChoice.papel:
        return 'Papel';
      case RpsChoice.tijera:
        return 'Tijera';
      default:
        return '—'; 
        // Si no hay elección aún
    }
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal del juego
    return Column(
      children: [
        // Card para mostrar puntajes
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ScoreTile(label: 'Usuario', score: _scoreUser),
                _ScoreTile(label: 'Dispositivo', score: _scoreCpu),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Texto que muestra resultado de la ronda
        Text(
          _resultado,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        // Chips mostrando la elección de usuario y CPU
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ChoiceChip(label: 'Tú', value: _labelFor(_user)),
            _ChoiceChip(label: 'CPU', value: _labelFor(_cpu)),
          ],
        ),
        const SizedBox(height: 16),
        // Botones para elegir Piedra, Papel o Tijera
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: () => _play(RpsChoice.piedra),
              icon: Icon(_iconFor(RpsChoice.piedra)),
              label: const Text('Piedra'),
            ),
            ElevatedButton.icon(
              onPressed: () => _play(RpsChoice.papel),
              icon: Icon(_iconFor(RpsChoice.papel)),
              label: const Text('Papel'),
            ),
            ElevatedButton.icon(
              onPressed: () => _play(RpsChoice.tijera),
              icon: Icon(_iconFor(RpsChoice.tijera)),
              label: const Text('Tijera'),
            ),
          ],
        ),
        const Spacer(),
        // Botón para reiniciar marcador
        Align(
          alignment: Alignment.centerRight,
          child: OutlinedButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.refresh),
            label: const Text('Reiniciar marcador'),
          ),
        ),
      ],
    );
  }
}

// 🔹 Widget para mostrar el puntaje de un jugador
class _ScoreTile extends StatelessWidget {
  final String label;
  final int score;
  const _ScoreTile({required this.label, required this.score});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label), 
        Text('$score', style: const TextStyle(fontSize: 28)), 
        // Número del puntaje
      ],
    );
  }
}

// 🔹 Widget para mostrar la elección como Chip
class _ChoiceChip extends StatelessWidget {
  final String label;
  final String value;
  const _ChoiceChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
