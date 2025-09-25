import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer/back button

import 'nota_detalle_page.dart'; 
// Página de detalle de nota para edición

// 📌 Widget principal de la página de notas
class NotasPage extends StatefulWidget {
  const NotasPage({super.key}); 
  // Constructor constante para optimización y uso de clave

  @override
  State<NotasPage> createState() => _NotasPageState(); 
  // Crea el estado mutable asociado
}

// 📌 Clase privada que maneja el estado de NotasPage
class _NotasPageState extends State<NotasPage> {
  final List<Map<String, String>> _notas = []; 
  // Lista que almacenará todas las notas
  final TextEditingController _tituloController = TextEditingController(); 
  // Controlador para el campo de nuevo título

  // 🔹 Método para agregar una nueva nota
  void _agregarNota() {
    if (_tituloController.text.trim().isEmpty) return; 
    // No agrega si el campo está vacío

    setState(() {
      _notas.add({
        "titulo": _tituloController.text.trim(), 
        "contenido": "", 
        // Nueva nota con contenido vacío
      });
    });

    _tituloController.clear(); 
    // Limpia el campo de texto después de agregar
  }

  // 🔹 Método para abrir una nota existente y editarla
  void _abrirNota(int index) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotaDetallePage(
          titulo: _notas[index]["titulo"]!, 
          contenido: _notas[index]["contenido"]!,
        ),
      ),
    );

    if (resultado != null && resultado is Map<String, String>) {
      setState(() {
        _notas[index] = resultado; 
        // Actualiza la nota con los cambios realizados
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal de la página de notas
    return AppShell(
      title: "Notas", 
      // Título del AppBar
      showBack: true, 
      // Botón de regreso habilitado
      body: Column(
        children: [
          // Formulario para agregar nueva nota
          Padding(
            padding: const EdgeInsets.all(16), 
            child: Row(
              children: [
                Expanded(
                  child: Material(
                    elevation: 4, 
                    // Sombra del TextField
                    borderRadius: BorderRadius.circular(12), 
                    child: TextField(
                      controller: _tituloController, 
                      // Controlador del título
                      decoration: InputDecoration(
                        labelText: "Título de la nota", 
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12), 
                // Espaciado entre TextField y botón
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 14),
                  ),
                  onPressed: _agregarNota, 
                  // Llama al método para agregar nota
                  child: const Text(
                    "Agregar",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),

          // Lista de notas existentes
          Expanded(
            child: _notas.isEmpty
                ? const Center(
                    child: Text(
                      "No hay notas aún. Agrega una nueva ✍️", 
                      // Mensaje cuando no hay notas
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _notas.length, 
                    // Número de notas
                    itemBuilder: (context, index) {
                      final nota = _notas[index]; 
                      // Nota actual
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 5,
                        child: ListTile(
                          leading: const Icon(Icons.note, color: Colors.deepPurple), 
                          // Icono de nota
                          title: Text(
                            nota["titulo"]!, 
                            // Título de la nota
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey), 
                          // Icono de navegación
                          onTap: () => _abrirNota(index), 
                          // Abre la nota para editar
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
