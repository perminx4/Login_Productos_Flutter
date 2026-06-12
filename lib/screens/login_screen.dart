import 'package:flutter/material.dart';
import '../models/usuario.dart';
import 'product_entry_screen.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});
  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final usuario = TextEditingController();
  final contrasena = TextEditingController();
  String mensaje = '';

  void ingresar() {
    if (usuario.text.isEmpty || contrasena.text.isEmpty) {
      setState(() => mensaje = 'Completá todos los campos.');
    } else if (usuario.text == Usuario.registrado.nombre && contrasena.text == Usuario.registrado.contrasena) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PantallaProductos()));
    } else {
      setState(() => mensaje = 'Usuario o contraseña incorrectos.');
    }
  }

  @override
  void dispose() { usuario.dispose(); contrasena.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(controller: usuario, decoration: const InputDecoration(labelText: 'Usuario')),
              TextField(controller: contrasena, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: ingresar, child: const Text('Ingresar')),
              Text(mensaje, style: const TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ),
    );
  }
}