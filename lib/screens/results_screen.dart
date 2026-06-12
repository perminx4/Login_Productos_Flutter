import 'package:flutter/material.dart';
import '../models/producto.dart';

class PantallaResultados extends StatelessWidget {
  final AlmacenProductos almacen;
  const PantallaResultados(this.almacen, {super.key});

  Widget _fila(String etiqueta, Producto? p) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(etiqueta, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text('${p?.nombre} — ${p?.descripcion}'),
      const Divider(),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultados')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _fila('Más caro',       almacen.masCaro),
            _fila('Más barato',     almacen.masBarato),
            _fila('Mayor cantidad', almacen.mayorCantidad),
            _fila('Menor cantidad', almacen.menorCantidad),
            Text('Precio promedio: \$${almacen.precioPromedio.toStringAsFixed(2)}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}