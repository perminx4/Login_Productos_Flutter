import 'package:flutter/material.dart';
import '../models/producto.dart';
import 'results_screen.dart';

class PantallaProductos extends StatefulWidget {
  const PantallaProductos({super.key});
  @override
  State<PantallaProductos> createState() => _PantallaProductosState();
}

class _PantallaProductosState extends State<PantallaProductos> {
  final nombre = TextEditingController();
  final descripcion = TextEditingController();
  final precio = TextEditingController();
  final cantidad = TextEditingController();
  final almacen = AlmacenProductos();
  String mensaje = '';

  void cargarProducto() {
    if (nombre.text.isEmpty || descripcion.text.isEmpty || precio.text.isEmpty || cantidad.text.isEmpty) {
      setState(() => mensaje = 'Completá todos los campos.');
      return;
    }
    final p = double.tryParse(precio.text.replaceAll(',', '.'));
    final c = int.tryParse(cantidad.text);
    if (p == null || c == null) {
      setState(() => mensaje = 'Precio y cantidad deben ser números.');
      return;
    }
    almacen.agregar(Producto(nombre.text, descripcion.text, p, c));
    nombre.clear(); descripcion.clear(); precio.clear(); cantidad.clear();
    setState(() => mensaje = 'Producto cargado (total: ${almacen.cantidad}).');
  }

  void calcular() {
    if (almacen.estaVacio) {
      setState(() => mensaje = 'Cargá al menos un producto.');
      return;
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => PantallaResultados(almacen)));
  }

  @override
  void dispose() { nombre.dispose(); descripcion.dispose(); precio.dispose(); cantidad.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cargar productos')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: nombre,      decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(controller: descripcion, decoration: const InputDecoration(labelText: 'Descripción')),
            TextField(controller: precio,      decoration: const InputDecoration(labelText: 'Precio'),   keyboardType: TextInputType.number),
            TextField(controller: cantidad,    decoration: const InputDecoration(labelText: 'Cantidad'), keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: cargarProducto, child: const Text('Ingresar producto')),
            ElevatedButton(onPressed: calcular,       child: const Text('Calcular')),
            const SizedBox(height: 10),
            Text(mensaje),
          ],
        ),
      ),
    );
  }
}