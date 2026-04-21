import 'package:joseandres_examen_prueba2/joseandres_examen_prueba2.dart' as joseandres_examen_prueba2;
import 'package:joseandres_examen_prueba2/vehiculo.dart';


void main() {
  SistemaVehiculo sistema = SistemaVehiculo();

  var v1 = Vehiculo("Toyota", 4, 140, 200, 2022, 150000, TipoVehiculo.automovil, true);
  var v2 = Vehiculo("Yamaha", 2, 250, 180, 2019, 23000, TipoVehiculo.motocicleta, true);
  var v3 = Vehiculo("Nissan", 4, 2000, 150, 2021, 200000, TipoVehiculo.camioneta, false);
  var v4 = Vehiculo("Honda", 2, 30,150, 2026, 35000,TipoVehiculo.motocicleta, true);

  sistema.agregarVehiculo(v1);
  sistema.agregarVehiculo(v2);
  sistema.agregarVehiculo(v3);
  sistema.agregarVehiculo(v4);

  sistema.mostrarVehiculos();
  sistema.contarModernos();
  sistema.promedioPrecios();
}