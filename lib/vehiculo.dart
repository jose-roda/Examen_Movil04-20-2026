
enum TipoVehiculo { automovil, motocicleta, camioneta }

class Vehiculo {
  static const double pesoauto = 1500;

  final String? _nombrevehiculo;
  final int _cantidadderueda;
  final double _pesokilogramo;
  final double _volocidadmaxima;
  final int _anofabricacionn;
  final double _precioenboliviano;
  final TipoVehiculo _tipo;
  final bool esObservable;

  Vehiculo(
      this._nombrevehiculo,
      this._cantidadderueda,
      this._pesokilogramo,
      this._volocidadmaxima,
      this._anofabricacionn,
      this._precioenboliviano,
      this._tipo,
      this.esObservable,
      );


  void imprimir() {
    print('Nombre del vehiculo: $_nombrevehiculo');
    print('Cantidad de ruedas: $_cantidadderueda');
    print('Peso en kg: $_pesokilogramo');
    print('Velocidad maxima km/h: $_volocidadmaxima');
    print('Año de fabricacion: $_anofabricacionn');
    print('Precio en Bs: $_precioenboliviano');
    print('Tipo: $_tipo');
    print('Disponible: $esObservable');
  }
}

class ServicioVehiculo {
  double calcularRelacion(Vehiculo vehiculo) {
    return vehiculo._volocidadmaxima / vehiculo._pesokilogramo;
  }

  bool esModerno(Vehiculo vehiculo) {
    return vehiculo._anofabricacionn >= 2020;
  }

  bool esLiviano(Vehiculo vehiculo) {
    return vehiculo._pesokilogramo < Vehiculo.pesoauto;
  }
}

class SistemaVehiculo {
  final List<Vehiculo> vehiculos = [];
  final ServicioVehiculo servicio = ServicioVehiculo();

  void agregarVehiculo(Vehiculo vehiculo) {
    vehiculos.add(vehiculo);
  }

  void mostrarVehiculos() {
    for (var vehiculo in vehiculos) {
      vehiculo.imprimir();
      print('Relacion velocidad/peso: ${servicio.calcularRelacion(vehiculo)}');
      print('¿Es moderno?: ${servicio.esModerno(vehiculo)}');
      print('¿Es liviano?: ${servicio.esLiviano(vehiculo)}');

    }
  }

  void contarModernos() {
    int contador = 0;
    for (var v in vehiculos) {
      if (servicio.esModerno(v)) {
        contador++;
      }
    }
    print('Cantidad de vehiculos modernos: $contador');
  }

  void promedioPrecios() {
    double suma = 0;
    for (var v in vehiculos) {
      suma += v._precioenboliviano;
    }
    double promedio = suma / vehiculos.length;
    print('Promedio de precios: $promedio Bs');
  }
}