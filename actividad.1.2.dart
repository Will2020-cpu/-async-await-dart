import 'dart:math';

void main() async {
  print("BIENVENIDO A BUSQUEDA DE PEDIDOS");
  ServicioPedidos servicio = ServicioPedidos();
  var random = new Random();

  // Buscar un pedido individual
  try {
    Pedido pedido = await servicio.buscarPedido(random.nextInt(4));
    print("Pedido encontrado: ${pedido.nombre}");
  } on PedidoNoEncontrado catch (e) {
    print(e);
  } on TimeoutException catch (e) {
    print(e);
  } catch (e) {
    print("Error: $e");
  }
}

class TimeoutException implements Exception {
  String message;

  TimeoutException([this.message = "LA BUSQUEDA TARDO DEMASIADO TIEMPO!"]);

  @override
  String toString() {
    return 'TimeoutException{message: $message}';
  }
}

class PedidoNoEncontrado implements Exception {
  String message;
  PedidoNoEncontrado([this.message = "EL PEDIDO NO FUE ENCONTRADO!"]);

  @override
  toString() {
    return 'PedidoNoEncontrado{message: $message}';
  }
}

class ServicioPedidos {
  var random = Random();

  List<Pedido> pedidos = [
    Pedido(1, "PC"),
    Pedido(2, "Celular"),
    Pedido(3, "Televisor"),
  ];

  Future<Pedido> buscarPedido(int id) async {
    try {
      Pedido pedido = await Future.delayed(
        Duration(seconds: random.nextInt(3) + 1),
        () {
          if (random.nextInt(5) == 0) {
            throw Exception("Error conectando a la base de datos");
          }
          for (var pedido in pedidos) {
            if (pedido.id == id) {
              return pedido;
            }
          }

          throw PedidoNoEncontrado("Pedido con id $id no encontrado");
        },
      ).timeout(Duration(seconds: 2));

      return pedido;
    } on TimeoutException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Pedido>> buscarVariosPedidos(List<int> ids) async {
    return await Future.wait(ids.map((id) => buscarPedido(id)));
  }
}

class Pedido {
  int id = 0;
  String nombre = "";
  Pedido(int id, String nombre) {
    this.id = id;
    this.nombre = nombre;
  }
}
