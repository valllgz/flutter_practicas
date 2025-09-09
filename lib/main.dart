import 'package:flutter/material.dart';
import 'practica1.dart';
import 'practica2.dart';
import 'practica4.dart';
import 'practica5.dart'; // Drawer + RPS

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MenuPrincipal(),
    );
  }
}

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Menú de Prácticas',
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Practica1()),
                );
              },
              child: const Text('Práctica 1: Hola Mundo Estático'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Practica2()),
                );
              },
              child: const Text('Práctica 2: Hola Mundo Dinámico'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Practica4()),
                );
              },
              child: const Text('Práctica 4: Formulario con validación'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Practica5Home()),
                );
              },
              child: const Text('Práctica 5: Drawer + RPS'),
            ),
          ],
        ),
      ),
    );
  }
}
