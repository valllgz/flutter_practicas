import 'package:flutter/material.dart';
import 'practica5.dart'; // AppShell para Drawer global

class Practica4 extends StatefulWidget {
  const Practica4({super.key});

  @override
  State<Practica4> createState() => _Practica4State();
}

class _Practica4State extends State<Practica4> {
  final _formKey = GlobalKey<FormState>();
  AutovalidateMode _avMode = AutovalidateMode.disabled;

  final _nombreCtrl = TextEditingController();
  final _emailCtrl  = TextEditingController();
  final _passCtrl   = TextEditingController();
  final _confCtrl   = TextEditingController();

  final _nombreFocus = FocusNode();
  final _emailFocus  = FocusNode();
  final _passFocus   = FocusNode();
  final _confFocus   = FocusNode();

  bool _obscurePass = true;
  bool _obscureConf = true;
  bool _aceptaTerminos = false;

  @override
  void dispose() {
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

  String? _valNombre(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'El nombre es obligatorio';
    if (s.length < 3) return 'Mínimo 3 caracteres';
    return null;
  }

  String? _valEmail(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return 'El email es obligatorio';
    final re = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[\w\-]{2,}$');
    if (!re.hasMatch(s)) return 'Formato de email inválido';
    return null;
  }

  String? _valPass(String? v) {
    final s = v ?? '';
    if (s.isEmpty) return 'La contraseña es obligatoria';
    if (s.length < 6) return 'Mínimo 6 caracteres';
    return null;
  }

  String? _valConf(String? v) {
    final s = v ?? '';
    if (s.isEmpty) return 'Confirma tu contraseña';
    if (s != _passCtrl.text) return 'Las contraseñas no coinciden';
    return null;
  }

  void _enviar() {
    setState(() => _avMode = AutovalidateMode.always);
    final ok = _formKey.currentState!.validate();

    if (!_aceptaTerminos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes aceptar los términos.')),
      );
      return;
    }
    if (!ok) return;

    final nombre = _nombreCtrl.text.trim();
    final email  = _emailCtrl.text.trim();
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Registrado: $nombre ($email)')),
    );
  }

  void _limpiar() {
    _formKey.currentState?.reset();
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
  }

  InputDecoration _dec(String label, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Práctica 4 — Registro',
      body: SafeArea(
        child: Form(
          key: _formKey,
          autovalidateMode: _avMode,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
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
              TextFormField(
                controller: _passCtrl,
                focusNode: _passFocus,
                obscureText: _obscurePass,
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
              ),
              const SizedBox(height: 12),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _aceptaTerminos,
                onChanged: (v) => setState(() => _aceptaTerminos = v ?? false),
                title: const Text('Acepto los términos y condiciones'),
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 16),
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
