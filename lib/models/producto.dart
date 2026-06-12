class Producto {
  final String nombre, descripcion;
  final double precio;
  final int cantidad;
  const Producto(this.nombre, this.descripcion, this.precio, this.cantidad);
}

class _Nodo {
  final Producto dato;
  final _Nodo? siguiente;
  const _Nodo(this.dato, this.siguiente);
}

class AlmacenProductos {
  _Nodo? _cabeza;
  int cantidad = 0;

  void agregar(Producto p) { _cabeza = _Nodo(p, _cabeza); cantidad++; }
  bool get estaVacio => _cabeza == null;

  Producto? get masCaro {
    var mejor = _cabeza?.dato;
    var actual = _cabeza?.siguiente;
    while (actual != null) { if (actual.dato.precio > mejor!.precio) mejor = actual.dato; actual = actual.siguiente; }
    return mejor;
  }

  Producto? get masBarato {
    var mejor = _cabeza?.dato;
    var actual = _cabeza?.siguiente;
    while (actual != null) { if (actual.dato.precio < mejor!.precio) mejor = actual.dato; actual = actual.siguiente; }
    return mejor;
  }

  Producto? get mayorCantidad {
    var mejor = _cabeza?.dato;
    var actual = _cabeza?.siguiente;
    while (actual != null) { if (actual.dato.cantidad > mejor!.cantidad) mejor = actual.dato; actual = actual.siguiente; }
    return mejor;
  }

  Producto? get menorCantidad {
    var mejor = _cabeza?.dato;
    var actual = _cabeza?.siguiente;
    while (actual != null) { if (actual.dato.cantidad < mejor!.cantidad) mejor = actual.dato; actual = actual.siguiente; }
    return mejor;
  }

  double get precioPromedio {
    double suma = 0; var actual = _cabeza;
    while (actual != null) { suma += actual.dato.precio; actual = actual.siguiente; }
    return cantidad == 0 ? 0 : suma / cantidad;
  }
}