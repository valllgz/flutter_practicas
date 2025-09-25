import 'package:flutter/material.dart'; 
// Importa el paquete principal de Flutter para usar widgets y UI

import '../widgets/app_shell.dart'; 
// Layout base personalizado con AppBar y Drawer/back button

// 📌 Widget principal de la práctica 4 (registro)
class Practica4 extends StatefulWidget {
  const Practica4({super.key}); 
  // Constructor constante para optimización y uso de clave

  @override
  State<Practica4> createState() => _Practica4State(); 
  // Crea el estado mutable asociado a este widget
}

// 📌 Clase privada que maneja el estado de Practica4
class _Practica4State extends State<Practica4> {
  final _formKey = GlobalKey<FormState>(); 
  // Clave para manejar el estado del formulario
  AutovalidateMode _avMode = AutovalidateMode.disabled; 
  // Modo de validación automática inicial deshabilitado

  final _nombreCtrl = TextEditingController(); 
  final _emailCtrl  = TextEditingController(); 
  final _passCtrl   = TextEditingController(); 
  final _confCtrl   = TextEditingController(); 
  // Controladores para los campos de texto

  final _nombreFocus = FocusNode(); 
  final _emailFocus  = FocusNode(); 
  final _passFocus   = FocusNode(); 
  final _confFocus   = FocusNode(); 
  // FocusNodes para controlar el foco de cada campo

  bool _obscurePass = true; 
  bool _obscureConf = true; 
  bool _aceptaTerminos = false; 
  // Variables de estado: ocultar contraseñas y checkbox de aceptación

  @override
  void dispose() {
    // Limpieza de controladores y focus nodes al destruir el widget
    _nombreCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confCtrl.dispose();
    _nombreFocus.dispose();
    _emailFocus.dispose();
    _passFocus.dispose();
    _confFocus.dispose();
    super.dispose();
  }

  // 🔹 Validación de nombre
  String? _valNombre(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'El nombre es obligatorio';
    if (s.length < 3) return 'Mínimo 3 caracteres';
    return null;
  }

  // 🔹 Validación de email con expresión regular
  String? _valEmail(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'El email es obligatorio';
    final re = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!re.hasMatch(s)) return 'Formato de email inválido';
    return null;
  }

  // 🔹 Validación de contraseña
  String? _valPass(String? v) {
    final s = v ?? '';
    if (s.isEmpty) return 'La contraseña es obligatoria';
    if (s.length < 6) return 'Mínimo 6 caracteres';
    return null;
  }

  // 🔹 Validación de confirmación de contraseña
  String? _valConf(String? v) {
    final s = v ?? '';
    if (s.isEmpty) return 'Confirma tu contraseña';
    if (s != _passCtrl.text) return 'Las contraseñas no coinciden';
    return null;
  }

  // 🔹 Método para enviar formulario
  void _enviar() {
    setState(() => _avMode = AutovalidateMode.always); 
    // Activa validación automática
    final ok = _formKey.currentState!.validate(); 
    // Valida todos los campos

    if (!_aceptaTerminos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes aceptar los términos.')), 
        // Muestra mensaje si no acepta términos
      );
      return;
    }
    if (!ok) return; 
    // Si el formulario no es válido, no continuar

    final nombre = _nombreCtrl.text.trim(); 
    final email  = _emailCtrl.text.trim();
    FocusScope.of(context).unfocus(); 
    // Quita el foco del teclado
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Registrado: $nombre ($email)')), 
      // Muestra mensaje de registro exitoso
    );
  }

  // 🔹 Método para limpiar formulario
  void _limpiar() {
    _formKey.currentState?.reset(); 
    // Resetea estado del formulario
    _nombreCtrl.clear();
    _emailCtrl.clear();
    _passCtrl.clear();
    _confCtrl.clear();
    setState(() {
      _avMode = AutovalidateMode.disabled; 
      _aceptaTerminos = false;
      _obscurePass = true;
      _obscureConf = true;
    });
    FocusScope.of(context).unfocus(); 
    // Quita foco del teclado
  }

  // 🔹 Método para decoración de Input
  InputDecoration _dec(String label, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      labelText: label, 
      // Etiqueta del campo
      prefixIcon: Icon(icon), 
      // Icono al inicio
      suffixIcon: suffix, 
      // Icono al final (opcional)
      border: const OutlineInputBorder(), 
      // Borde del campo
    );
  }

  @override
  Widget build(BuildContext context) {
    // Construye UI de la práctica 4
    return AppShell(
      title: 'Práctica 4 — Registro', 
      showBack: true, 
      // Botón de regreso habilitado
      body: SafeArea(
        child: Form(
          key: _formKey, 
          // Clave del formulario
          autovalidateMode: _avMode, 
          // Modo de validación
          child: ListView(
            padding: const EdgeInsets.all(16), 
            // Espaciado de la lista
            children: [
              // Campo Nombre
              TextFormField(
                controller: _nombreCtrl,
                focusNode: _nombreFocus,
                textInputAction: TextInputAction.next,
                validator: _valNombre,
                decoration: _dec('Nombre', Icons.person),
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_emailFocus),
              ),
              const SizedBox(height: 12),

              // Campo Email
              TextFormField(
                controller: _emailCtrl,
                focusNode: _emailFocus,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: _valEmail,
                decoration: _dec('Email', Icons.email),
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_passFocus),
              ),
              const SizedBox(height: 12),

              // Campo Contraseña
              TextFormField(
                controller: _passCtrl,
                focusNode: _passFocus,
                obscureText: _obscurePass, 
                // Oculta caracteres
                textInputAction: TextInputAction.next,
                validator: _valPass,
                decoration: _dec(
                  'Contraseña',
                  Icons.lock,
                  suffix: IconButton(
                    tooltip: _obscurePass ? 'Mostrar' : 'Ocultar',
                    icon: Icon(
                      _obscurePass ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () =>
                        setState(() => _obscurePass = !_obscurePass),
                  ),
                ),
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_confFocus),
              ),
              const SizedBox(height: 12),

              // Campo Confirmar Contraseña
              TextFormField(
                controller: _confCtrl,
                focusNode: _confFocus,
                obscureText: _obscureConf,
                textInputAction: TextInputAction.done,
                validator: _valConf,
                decoration: _dec(
                  'Confirmar contraseña',
                  Icons.lock_outline,
                  suffix: IconButton(
                    tooltip: _obscureConf ? 'Mostrar' : 'Ocultar',
                    icon: Icon(
                      _obscureConf ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () =>
                        setState(() => _obscureConf = !_obscureConf),
                  ),
                ),
                onFieldSubmitted: (_) => _enviar(), 
                // Envía formulario al presionar Enter
              ),
              const SizedBox(height: 12),

              // Checkbox de aceptación de términos
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _aceptaTerminos,
                onChanged: (v) => setState(() => _aceptaTerminos = v ?? false),
                title: const Text('Acepto los términos y condiciones'),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 16),

              // Botones Enviar y Limpiar
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _enviar, 
                      icon: const Icon(Icons.check), 
                      label: const Text('Enviar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _limpiar, 
                      icon: const Icon(Icons.refresh), 
                      label: const Text('Limpiar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
