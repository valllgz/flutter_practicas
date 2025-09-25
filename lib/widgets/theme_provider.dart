import 'package:flutter/material.dart'; 
// Importa Flutter para usar ChangeNotifier y ThemeMode

/// Proveedor para manejar el tema de la aplicación en memoria
class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false; 
  // Variable privada que indica si el tema oscuro está activo

  bool get isDarkMode => _isDarkMode; 
  // Getter público para consultar el estado actual del tema

  /// Retorna el modo de tema actual para MaterialApp
  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light; 
  // Devuelve ThemeMode.dark si _isDarkMode es true, sino ThemeMode.light

  /// Cambia entre modo oscuro y claro
  void toggleTheme(bool value) {
    _isDarkMode = value; 
    // Actualiza el estado del tema
    notifyListeners(); 
    // Notifica a todos los widgets que escuchan cambios para que se actualicen
  }
}
