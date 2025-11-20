import '../../domain/entities/pedido.dart';

class PedidoModel extends Pedido {
  PedidoModel({
    super.id,
    required super.numeroMesa,
    required super.clienteId,
    required super.platoId,
    super.nombreClienteAux,
    super.nombrePlatoAux,
  });

  factory PedidoModel.fromJson(Map<String, dynamic> json) {
    return PedidoModel(
      id: json['id'],
      numeroMesa: json['numeroMesa'],
      clienteId: json['cliente'] != null ? json['cliente']['id'] : 0,
      platoId: json['plato'] != null ? json['plato']['id'] : 0,
      nombreClienteAux: json['cliente'] != null
          ? json['cliente']['nombre']
          : '',
      nombrePlatoAux: json['plato'] != null ? json['plato']['nombre'] : '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'numeroMesa': numeroMesa,
      // Enviamos objetos anidados con solo el ID para que Spring Boot vincule las FK
      'cliente': {'id': clienteId},
      'plato': {'id': platoId},
    };
  }
}
