import 'package:flutter/material.dart';
import '../../data/repositories/pedido_repository_impl.dart';
import '../../domain/entities/pedido.dart';
import '../../domain/entities/plato.dart';
import '../../domain/entities/cliente.dart';

class PedidoListScreen extends StatefulWidget {
  const PedidoListScreen({super.key});
  @override
  State<PedidoListScreen> createState() => _PedidoListScreenState();
}

class _PedidoListScreenState extends State<PedidoListScreen> {
  final repo = PedidoRepositoryImpl();
  Future<void> _refresh() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista de Pedidos')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PedidoFormScreen()),
          );
          _refresh();
        },
      ),
      body: FutureBuilder<List<Pedido>>(
        future: repo.getPedidos(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data!;
          if (list.isEmpty) {
            return const Center(child: Text("No hay pedidos registrados"));
          }

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              final p = list[index];
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: CircleAvatar(child: Text(p.numeroMesa)),
                  title: Text("Mesa ${p.numeroMesa}"),
                  subtitle: Text(
                    "Cliente: ${p.nombreClienteAux ?? '...'} \nPlato: ${p.nombrePlatoAux ?? '...'}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await repo.deletePedido(p.id!);
                      _refresh();
                    },
                  ),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PedidoFormScreen(pedido: p),
                      ),
                    );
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

class PedidoFormScreen extends StatefulWidget {
  final Pedido? pedido;
  const PedidoFormScreen({super.key, this.pedido});
  @override
  State<PedidoFormScreen> createState() => _PedidoFormScreenState();
}

class _PedidoFormScreenState extends State<PedidoFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mesaCtrl = TextEditingController();
  final repo = PedidoRepositoryImpl();

  List<Plato> _platos = [];
  List<Cliente> _clientes = [];
  int? _selectedPlatoId;
  int? _selectedClienteId;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    final p = await repo.getPlatos();
    final c = await repo.getClientes();

    setState(() {
      _platos = p;
      _clientes = c;
      if (widget.pedido != null) {
        _mesaCtrl.text = widget.pedido!.numeroMesa;
        _selectedPlatoId = widget.pedido!.platoId;
        _selectedClienteId = widget.pedido!.clienteId;
      }
      _isLoading = false;
    });
  }

  void _save() async {
    if (_formKey.currentState!.validate()) {
      final p = Pedido(
        id: widget.pedido?.id,
        numeroMesa: _mesaCtrl.text,
        clienteId: _selectedClienteId!,
        platoId: _selectedPlatoId!,
      );
      if (widget.pedido == null) {
        await repo.createPedido(p);
      } else {
        await repo.updatePedido(p);
      }
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pedido == null ? 'Nuevo Pedido' : 'Editar Pedido'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    DropdownButtonFormField<int>(
                      initialValue: _selectedClienteId,
                      decoration: const InputDecoration(labelText: 'Cliente'),
                      items: _clientes
                          .map(
                            (c) => DropdownMenuItem(
                              value: c.id,
                              child: Text(c.nombre),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedClienteId = v),
                      validator: (v) => v == null ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<int>(
                      initialValue: _selectedPlatoId,
                      decoration: const InputDecoration(labelText: 'Plato'),
                      items: _platos
                          .map(
                            (p) => DropdownMenuItem(
                              value: p.id,
                              child: Text("${p.nombre} (S/.${p.precio})"),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedPlatoId = v),
                      validator: (v) => v == null ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _mesaCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Número de Mesa',
                      ),
                      validator: (v) => v!.isEmpty ? 'Requerido' : null,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _save,
                      child: const Text('Guardar'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
