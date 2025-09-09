import 'dart:math';
import 'package:flutter/material.dart';

// Importa tus prácticas
import 'practica1.dart';
import 'practica2.dart';
import 'practica4.dart';

/// ========= Shell reutilizable (AppBar + Drawer) =========
class AppShell extends StatelessWidget {
  final String title;
  final Widget body;
  const AppShell({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      drawer: const AppDrawer(),
      body: body,
    );
  }
}

/// Drawer (menú hamburguesa) visible en TODAS las pantallas
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.menu, size: 48),
                  SizedBox(height: 8),
                  Text('Menú de Prácticas', style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.looks_one),
              title: const Text('Práctica 1'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Practica1()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text('Práctica 2'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Practica2()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.looks_4),
              title: const Text('Práctica 4 — Formulario'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Practica4()),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.sports_martial_arts),
              title: const Text('Práctica 5 — Juego RPS'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Practica5Home()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// ========= Pantalla principal de la práctica 5 (usa AppShell) =========
class Practica5Home extends StatelessWidget {
  const Practica5Home({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Práctica 5 — Drawer + RPS',
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: RpsGame(),
      ),
    );
  }
}

/// --- Juego: Piedra, Papel o Tijera ---
enum RpsChoice { piedra, papel, tijera }

class RpsGame extends StatefulWidget {
  const RpsGame({super.key});

  @override
  State<RpsGame> createState() => _RpsGameState();
}

class _RpsGameState extends State<RpsGame> {
  final _rand = Random();

  int _scoreUser = 0;
  int _scoreCpu = 0;

  RpsChoice? _user;
  RpsChoice? _cpu;
  String _resultado = 'Elige una opción para jugar';

  void _play(RpsChoice user) {
    final cpu = RpsChoice.values[_rand.nextInt(3)];
    final res = _roundResult(user, cpu);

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

  int _roundResult(RpsChoice u, RpsChoice c) {
    if (u == c) return 0;
    if ((u == RpsChoice.piedra && c == RpsChoice.tijera) ||
        (u == RpsChoice.papel && c == RpsChoice.piedra) ||
        (u == RpsChoice.tijera && c == RpsChoice.papel)) {
      return 1;
    }
    return -1;
  }

  void _reset() {
    setState(() {
      _scoreUser = 0;
      _scoreCpu = 0;
      _user = null;
      _cpu = null;
      _resultado = 'Elige una opción para jugar';
    });
  }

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
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
        Text(
          _resultado,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _ChoiceChip(label: 'Tú', value: _labelFor(_user)),
            _ChoiceChip(label: 'CPU', value: _labelFor(_cpu)),
          ],
        ),
        const SizedBox(height: 16),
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
      ],
    );
  }
}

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
