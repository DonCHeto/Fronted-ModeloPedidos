import 'package:flutter/material.dart';
import '../../data/repositories/pedido_repository_impl.dart';
import '../../domain/entities/cliente.dart';

class ClienteListScreen extends StatefulWidget {
  const ClienteListScreen({super.key});
  @override
  State<ClienteListScreen> createState() => _ClienteListScreenState();
}

class _ClienteListScreenState extends State<ClienteListScreen> {
  final repo = PedidoRepositoryImpl();
  Future<void> _refresh() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Clientes')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ClienteFormScreen()),
          );
          _refresh();
        },
      ),
      body: FutureBuilder<List<Cliente>>(
        future: repo.getClientes(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data!;
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final c = list[index];
              return ListTile(
                leading: CircleAvatar(child: Text(c.nombre[0])),
                title: Text(c.nombre),
                subtitle: Text(c.telefono),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    await repo.deleteCliente(c.id);
                    _refresh();
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ClienteFormScreen extends StatefulWidget {
  const ClienteFormScreen({super.key});
  @override
  State<ClienteFormScreen> createState() => _ClienteFormScreenState();
}

class _ClienteFormScreenState extends State<ClienteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  final repo = PedidoRepositoryImpl();

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final nuevo = Cliente(
        id: 0,
        nombre: _nombreCtrl.text,
        telefono: _telCtrl.text,
      );
      await repo.createCliente(nuevo);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Cliente')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _telCtrl,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 20),
              FilledButton(onPressed: _save, child: const Text('Guardar')),
            ],
          ),
        ),
      ),
    );
  }
}
