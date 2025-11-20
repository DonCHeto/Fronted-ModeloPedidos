import '../../domain/entities/cliente.dart';

class ClienteModel extends Cliente {
  ClienteModel({
    required super.id,
    required super.nombre,
    required super.telefono,
  });

  factory ClienteModel.fromJson(Map<String, dynamic> json) {
    return ClienteModel(
      id: json['id'],
      nombre: json['nombre'],
      telefono: json['telefono'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'nombre': nombre, 'telefono': telefono};
  }
}
