import 'package:parcial_flutter/domain/entities/pedido.dart';
import 'package:parcial_flutter/domain/entities/plato.dart';
import 'package:parcial_flutter/domain/entities/cliente.dart';

abstract class HistoriaRepository {
  Future<List<Pedido>> getPedidos();

  Future<void> createPedido(Pedido pedido);

  Future<void> updatePedido(Pedido pedido);

  Future<void> deletePedido(int id);
  Future<List<Plato>> getPlatos();

  Future<void> createPlato(Plato plato);

  Future<void> deletePlato(int id);

  Future<List<Cliente>> getClientes();

  Future<void> createCliente(Cliente cliente);

  Future<void> deleteCliente(int id);
}
