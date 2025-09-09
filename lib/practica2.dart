import 'package:flutter/material.dart';
import 'practica5.dart'; // AppShell

class Practica2 extends StatefulWidget {
  const Practica2({super.key});

  @override
  State<Practica2> createState() => _Practica2State();
}

class _Practica2State extends State<Practica2> {
  final List<String> _items = <String>[];

  void _agregar() {
    setState(() {
      _items.add('Hola Mundo ${_items.length + 1}');
    });
  }

  void _limpiar() {
    setState(() => _items.clear());
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Práctica 2',
      body: Stack(
        children: [
          _items.isEmpty
              ? const Center(
                  child: Text(
                    'Toca + para agregar “Hola Mundo”.',
                    style: TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: _items.length,
                  separatorBuilder: (_, __) => const Divider(height: 12),
                  itemBuilder: (_, i) => Text(
                    _items[i],
                    style: const TextStyle(fontSize: 22),
                  ),
                ),
          Positioned(
            right: 16,
            bottom: 16,
            child: Column(
              children: [
                FloatingActionButton(
                  onPressed: _agregar,
                  tooltip: 'Agregar Hola Mundo',
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 12),
                FloatingActionButton.extended(
                  onPressed: _items.isEmpty ? null : _limpiar,
                  label: const Text('Limpiar'),
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
