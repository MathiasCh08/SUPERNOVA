import 'dart:async';
import 'dart:math';

class Ruta {
  String id;
  String nombreRuta; 
  String proximaSalida; 

  Ruta(this.id, this.nombreRuta, this.proximaSalida);
}

class Autobus {
  String idUnidad;
  String placa;
  Ruta rutaAsignada;
  int capacidadMaxima;
  int aforoActual;
  double latitud;
  double longitud;

  Autobus({
    required this.idUnidad,
    required this.placa,
    required this.rutaAsignada,
    required this.capacidadMaxima,
    required this.aforoActual,
    required this.latitud,
    required this.longitud,
  });

  void cambiarAforo(int nuevaCantidad) {
    if (nuevaCantidad >= 0 && nuevaCantidad <= capacidadMaxima) {
      aforoActual = nuevaCantidad;
    }
  }
}

class SistemaSupernova {
  List<Autobus> listaBuses = [];

  Autobus? buscarBusCercano(double miLat, double miLng, String idRutaBuscada) {
    Autobus? elMasCercano;
    double distanciaMasCorta = 999999.0;

    for (int i = 0; i < listaBuses.length; i++) {
      Autobus busActual = listaBuses[i];

      if (busActual.rutaAsignada.id == idRutaBuscada) {
        double resLat = busActual.latitud - miLat;
        double resLng = busActual.longitud - miLng;
        double distancia = sqrt((resLat * resLat) + (resLng * resLng));

        if (distancia < distanciaMasCorta) {
          distanciaMasCorta = distancia;
          elMasCercano = busActual;
        }
      }
    }
    return elMasCercano;
  }

  void encenderGpsSimulado(String idBus, Function onUpdate) {
    Timer.periodic(const Duration(seconds: 4), (t) {
      for (var bus in listaBuses) {
        if (bus.idUnidad == idBus) {
          bus.latitud += (Random().nextDouble() - 0.5) * 0.001;
          bus.longitud += (Random().nextDouble() - 0.5) * 0.001;
          onUpdate();
        }
      }
    });
  }
}