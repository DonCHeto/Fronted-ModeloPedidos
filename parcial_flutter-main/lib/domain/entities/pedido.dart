class Pedido {
  final int? id;
  final String numeroMesa;
  final int clienteId;
  final int platoId;
  final String? nombreClienteAux;
  final String? nombrePlatoAux;

  Pedido({
    this.id,
    required this.numeroMesa,
    required this.clienteId,
    required this.platoId,
    this.nombreClienteAux,
    this.nombrePlatoAux,
  });
}
