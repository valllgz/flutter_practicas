import 'package:flutter/material.dart'; 
// Importa Flutter para widgets y UI

// 📌 Widget de detalle de nota
class NotaDetallePage extends StatefulWidget {
  final String titulo; 
  final String contenido; 
  // Propiedades requeridas para inicializar la nota

  const NotaDetallePage({
    super.key,
    required this.titulo,
    required this.contenido,
  });

  @override
  State<NotaDetallePage> createState() => _NotaDetallePageState(); 
  // Crea el estado mutable asociado
}

// 📌 Clase privada que maneja el estado de NotaDetallePage
class _NotaDetallePageState extends State<NotaDetallePage> {
  late TextEditingController _tituloController; 
  late TextEditingController _contenidoController; 
  // Controladores para los TextFields del título y contenido

  @override
  void initState() {
    super.initState();
    _tituloController = TextEditingController(text: widget.titulo); 
    // Inicializa el TextField del título con el valor recibido
    _contenidoController = TextEditingController(text: widget.contenido); 
    // Inicializa el TextField del contenido
  }

  // 🔹 Método para guardar los cambios de la nota
  void _guardarNota() {
    Navigator.pop(context, {
      "titulo": _tituloController.text.trim(), 
      "contenido": _contenidoController.text.trim(),
      // Devuelve un Map con los datos actualizados al cerrar la página
    });
  }

  @override
  Widget build(BuildContext context) {
    // Construye la UI principal de la nota
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle de la Nota"), 
        // Título del AppBar
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), 
          // Icono de regreso
          onPressed: () => Navigator.pop(context), 
          // Regresa a la pantalla anterior
        ),
        actions: [
          IconButton(
            onPressed: _guardarNota, 
            // Guarda los cambios al presionar
            icon: const Icon(Icons.save),
            tooltip: "Guardar cambios",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20), 
        // Espaciado interno de la página
        child: Column(
          children: [
            // Campo para editar el título
            Material(
              elevation: 4, 
              // Sombra
              borderRadius: BorderRadius.circular(12), 
              // Bordes redondeados
              child: TextField(
                controller: _tituloController, 
                // Controlador del título
                decoration: InputDecoration(
                  labelText: "Título", 
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Campo para editar el contenido (expandible)
            Expanded(
              child: Material(
                elevation: 4, 
                borderRadius: BorderRadius.circular(12),
                child: TextField(
                  controller: _contenidoController, 
                  maxLines: null, 
                  // Permite varias líneas
                  expands: true, 
                  // Ocupa todo el espacio disponible
                  textAlignVertical: TextAlignVertical.top, 
                  // Alinea el texto al inicio
                  decoration: InputDecoration(
                    labelText: "Contenido", 
                    alignLabelWithHint: true, 
                    // Alinea la etiqueta con el texto
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      // Botón flotante para guardar
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _guardarNota, 
        // Llama a guardar la nota
        icon: const Icon(Icons.check),
        label: const Text("Guardar"),
      ),
    );
  }
}
