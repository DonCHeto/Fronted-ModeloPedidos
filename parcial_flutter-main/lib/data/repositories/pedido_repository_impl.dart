import 'package:dio/dio.dart';
import '../../domain/entities/pedido.dart';
import '../../domain/entities/plato.dart';
import '../../domain/entities/cliente.dart';
import '../models/pedido_model.dart';
import '../models/plato_model.dart';
import '../models/cliente_model.dart';

class PedidoRepositoryImpl {
  final Dio dio = Dio();
  // 10.0.2.2 es localhost para el emulador de Android
  final String baseUrl = 'http://10.0.2.2:8080/api';

  // ==========================================
  // PEDIDOS
  // ==========================================
  Future<List<Pedido>> getPedidos() async {
    final response = await dio.get('$baseUrl/pedidos');
    return (response.data as List).map((e) => PedidoModel.fromJson(e)).toList();
  }

  Future<void> createPedido(Pedido pedido) async {
    final model = PedidoModel(
      numeroMesa: pedido.numeroMesa,
      clienteId: pedido.clienteId,
      platoId: pedido.platoId,
    );
    await dio.post('$baseUrl/pedidos', data: model.toJson());
  }

  Future<void> updatePedido(Pedido pedido) async {
    final model = PedidoModel(
      id: pedido.id,
      numeroMesa: pedido.numeroMesa,
      clienteId: pedido.clienteId,
      platoId: pedido.platoId,
    );
    await dio.put('$baseUrl/pedidos/${pedido.id}', data: model.toJson());
  }

  Future<void> deletePedido(int id) async {
    await dio.delete('$baseUrl/pedidos/$id');
  }

  // ==========================================
  // PLATOS (CRUD + Dropdown)
  // ==========================================
  Future<List<Plato>> getPlatos() async {
    final response = await dio.get('$baseUrl/platos');
    return (response.data as List).map((e) => PlatoModel.fromJson(e)).toList();
  }

  Future<void> createPlato(Plato plato) async {
    final model = PlatoModel(
      id: 0, // ID temporal, el back lo genera
      nombre: plato.nombre,
      descripcion: plato.descripcion,
      precio: plato.precio,
    );
    await dio.post('$baseUrl/platos', data: model.toJson());
  }

  Future<void> deletePlato(int id) async {
    await dio.delete('$baseUrl/platos/$id');
  }

  // ==========================================
  // CLIENTES (CRUD + Dropdown)
  // ==========================================
  Future<List<Cliente>> getClientes() async {
    final response = await dio.get('$baseUrl/clientes');
    return (response.data as List)
        .map((e) => ClienteModel.fromJson(e))
        .toList();
  }

  Future<void> createCliente(Cliente cliente) async {
    final model = ClienteModel(
      id: 0,
      nombre: cliente.nombre,
      telefono: cliente.telefono,
    );
    await dio.post('$baseUrl/clientes', data: model.toJson());
  }

  Future<void> deleteCliente(int id) async {
    await dio.delete('$baseUrl/clientes/$id');
  }
}
