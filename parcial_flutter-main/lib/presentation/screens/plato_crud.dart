import 'package:flutter/material.dart';
import '../../data/repositories/pedido_repository_impl.dart';
import '../../domain/entities/plato.dart';

class PlatoListScreen extends StatefulWidget {
  const PlatoListScreen({super.key});
  @override
  State<PlatoListScreen> createState() => _PlatoListScreenState();
}

class _PlatoListScreenState extends State<PlatoListScreen> {
  final repo = PedidoRepositoryImpl();
  Future<void> _refresh() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gestión de Platos')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PlatoFormScreen()),
          );
          _refresh();
        },
      ),
      body: FutureBuilder<List<Plato>>(
        future: repo.getPlatos(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data!;
          return ListView.separated(
            itemCount: list.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final p = list[index];
              return ListTile(
                leading: const Icon(Icons.restaurant_menu),
                title: Text(p.nombre),
                subtitle: Text("S/. ${p.precio} - ${p.descripcion}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    await repo.deletePlato(p.id);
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

class PlatoFormScreen extends StatefulWidget {
  const PlatoFormScreen({super.key});
  @override
  State<PlatoFormScreen> createState() => _PlatoFormScreenState();
}

class _PlatoFormScreenState extends State<PlatoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _precioCtrl = TextEditingController();
  final repo = PedidoRepositoryImpl();

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final nuevo = Plato(
        id: 0,
        nombre: _nomCtrl.text,
        descripcion: _descCtrl.text,
        precio: double.parse(_precioCtrl.text),
      );
      await repo.createPlato(nuevo);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuevo Plato')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomCtrl,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: 'Descripción'),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _precioCtrl,
                decoration: const InputDecoration(labelText: 'Precio'),
                keyboardType: TextInputType.number,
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
