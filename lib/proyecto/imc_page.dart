import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer/back button

// 📌 Widget principal de la página de cálculo de IMC
class ImcPage extends StatefulWidget {
  const ImcPage({super.key}); 
  // Constructor constante para optimización y uso de clave

  @override
  State<ImcPage> createState() => _ImcPageState(); 
  // Crea el estado mutable asociado a este widget
}

// 📌 Clase privada que maneja el estado de ImcPage
class _ImcPageState extends State<ImcPage> {
  final _pesoController = TextEditingController(); 
  final _alturaController = TextEditingController(); 
  // Controladores para campos de peso y altura

  double? _imc; 
  // Almacena el valor calculado del IMC
  String _mensaje = ""; 
  // Almacena el mensaje según el IMC

  // 🔹 Método para calcular el IMC
  void _calcular() {
    final peso = double.tryParse(_pesoController.text); 
    final altura = double.tryParse(_alturaController.text); 
    // Convierte los textos a double

    if (peso != null && altura != null && altura > 0) {
      setState(() {
        _imc = peso / (altura * altura); 
        // Fórmula IMC

        // Determina mensaje según rango
        if (_imc! < 18.5) {
          _mensaje = "Bajo peso 😕";
        } else if (_imc! < 24.9) {
          _mensaje = "Peso normal ✅";
        } else if (_imc! < 29.9) {
          _mensaje = "Sobrepeso ⚠️";
        } else {
          _mensaje = "Obesidad ❌";
        }
      });
    }
  }

  // 🔹 Determina el color según el IMC
  Color _colorForResult() {
    if (_imc == null) return Colors.grey;
    if (_imc! < 18.5) return Colors.orange;
    if (_imc! < 24.9) return Colors.green;
    if (_imc! < 29.9) return Colors.deepOrange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal de la página IMC
    return AppShell(
      title: "Calculadora IMC", 
      // Título del AppBar
      showBack: true, 
      // Habilita botón de regreso
      body: Padding(
        padding: const EdgeInsets.all(16), 
        // Espaciado interno
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          // Ocupa todo el ancho
          children: [
            // Card con campos de entrada
            Card(
              elevation: 4, 
              // Sombra
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), 
                // Bordes redondeados
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Campo de Peso
                    TextField(
                      controller: _pesoController,
                      keyboardType: TextInputType.number, 
                      // Teclado numérico
                      decoration: InputDecoration(
                        labelText: "Peso (kg)", 
                        prefixIcon: const Icon(Icons.monitor_weight),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Campo de Altura
                    TextField(
                      controller: _alturaController,
                      keyboardType: TextInputType.number, 
                      decoration: InputDecoration(
                        labelText: "Altura (m)", 
                        prefixIcon: const Icon(Icons.height),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Botón para calcular IMC
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: const Color.fromARGB(255, 166, 154, 188),
              ),
              onPressed: _calcular, 
              // Llama al método _calcular
              icon: const Icon(Icons.calculate),
              label: const Text("Calcular", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            // Mostrar resultado si ya se calculó
            if (_imc != null)
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                color: _colorForResult().withOpacity(0.2), 
                // Fondo según rango de IMC
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Texto con valor IMC
                      Text(
                        "IMC: ${_imc!.toStringAsFixed(2)}", 
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: _colorForResult(), 
                          // Color según rango
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Texto con mensaje según IMC
                      Text(
                        _mensaje,
                        style: TextStyle(
                          fontSize: 18,
                          color: _colorForResult(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
