import 'package:flutter/material.dart';
import '../CRUD/contacto_dao.dart';
import '../models/contacto.dart';

class ListaContactos extends StatefulWidget {
  const ListaContactos({super.key});

  @override
  State<ListaContactos> createState() => _ListaContactosState();
}

class _ListaContactosState extends State<ListaContactos> {
  final ContactoDao dao = ContactoDaoImpl();
  List<Contacto> contactos = [];

  @override
  void initState() {
    super.initState();
    cargarContactos();
  }

  Future<void> cargarContactos() async {
    contactos = await dao.getContactos();
    setState(() {});
  }

  Future<void> mostrarFormularioContacto([Contacto? contacto]) async {
    final nombreController = TextEditingController(
      text: contacto?.nombre ?? '',
    );
    final telefonoController = TextEditingController(
      text: contacto?.telefono ?? '',
    );
    final esNuevo = contacto == null;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(esNuevo ? 'Agregar contacto' : 'Editar contacto'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(labelText: 'Nombre'),
              ),
              TextField(
                controller: telefonoController,
                decoration: const InputDecoration(labelText: 'Teléfono'),
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () async {
                final nombre = nombreController.text.trim();
                final telefono = telefonoController.text.trim();

                if (nombre.isEmpty || telefono.isEmpty) return;

                if (esNuevo) {
                  await dao.insertContacto(
                    Contacto(nombre: nombre, telefono: telefono),
                  );
                } else {
                  final contactoId = contacto?.id;
                  if (contactoId == null) return;

                  await dao.updateContacto(
                    Contacto(
                      id: contactoId,
                      nombre: nombre,
                      telefono: telefono,
                    ),
                  );
                }

                Navigator.of(dialogContext).pop();
              },
              child: Text(esNuevo ? 'Crear' : 'Actualizar'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    await cargarContactos();
  }

  Future<void> eliminarContacto(int id) async {
    await dao.deleteContacto(id);
    await cargarContactos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contactos')),
      body: contactos.isEmpty
          ? const Center(
              child: Text('No hay contactos. Usa el botón + para agregar uno.'),
            )
          : ListView.builder(
              itemCount: contactos.length,
              itemBuilder: (context, index) {
                final c = contactos[index];
                return ListTile(
                  title: Text(c.nombre),
                  subtitle: Text(c.telefono),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => mostrarFormularioContacto(c),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: c.id != null
                            ? () => eliminarContacto(c.id!)
                            : null,
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => mostrarFormularioContacto(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
