import 'dart:math';

void main (){
  print("BIENVENIDO A BUSQUEDA DE PEDIDOS");
}

class PedidoNoEncontrado implements Exception{
  String message;
  PedidoNoEncontrado([this.message = "EL PEDIDO NO FUE ENCONTRADO!"]);
  
  @override
  toString(){
    return 'PedidoNoEncontrado{message: $message}';
  }
}

class ServicioPedidos{
  var random = Random();
  
  List<Pedido> pedidos = [
    Pedido(1, "PC"),
    Pedido(2, "Celular"),
    Pedido(3, "Televisor")
  ];
  
  Future<Pedido> buscarPedido(int id) async{
    await Future.delayed(Duration(seconds: random.nextInt(3) + 1));
    
    if(random.nextInt(5) == 0){
      throw Exception("Error conectando a la base de datos");
    }
    
    for(var pedido in pedidos){
      if(pedido.id == id){
        return pedido;
      }
    }  
    throw PedidoNoEncontrado("Pedido con $id no encontrado");
  } 
}

class Pedido{
  int id = 0;
  String nombre = "";
  Pedido(int id, String nombre){
    this.id = id;
    this.nombre = nombre;
  }
  
}