import 'package:flutter/material.dart';
import 'practica5.dart'; // para usar AppShell (Drawer global)

class Practica1 extends StatefulWidget {
  const Practica1({super.key});

  @override
  State<Practica1> createState() => _Practica1State();
}

class _Practica1State extends State<Practica1> {
  bool _mostrar = false;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Práctica 1',
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton.icon(
              icon: Icon(_mostrar ? Icons.visibility_off : Icons.visibility),
              label: Text(_mostrar ? 'Ocultar' : 'Mostrar'),
              onPressed: () => setState(() => _mostrar = !_mostrar),
            ),
            const SizedBox(height: 16),
            if (_mostrar)
              Expanded(
                child: ListView.separated(
                  itemCount: 10,
                  separatorBuilder: (_, __) => const Divider(height: 8),
                  itemBuilder: (context, i) => Text(
                    'Hola Mundo ${i + 1}',
                    style: const TextStyle(fontSize: 22),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
