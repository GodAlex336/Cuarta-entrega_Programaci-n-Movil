import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user.dart';
import 'add.dart';

class DetailUser extends StatefulWidget {
  final User user;

  const DetailUser({super.key, required this.user});

  @override
  State<DetailUser> createState() => _DetailUserState();
}

class _DetailUserState extends State<DetailUser> {
  late User _user;

  @override
  void initState() {
    super.initState();
    _user = widget.user;
  }

  Future<void> _editUser() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddUser(editUser: _user)),
    );

    if (result != null) {
      final index = listUser.indexWhere((u) => u.id == _user.id);
      if (index != -1) {
        listUser[index] = result;
      }
      setState(() => _user = result);
    }
  }

  void _deleteUser() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar usuario'),
        content: Text('¿Seguro que deseas eliminar a ${_user.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              listUser.removeWhere((u) => u.id == _user.id);
              Navigator.pop(ctx); // cierra el diálogo
              Navigator.pop(context, 'deleted'); // vuelve a la lista
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle Usuario'),
        actions: [
          IconButton(onPressed: _editUser, icon: const Icon(Icons.edit)),
          IconButton(onPressed: _deleteUser, icon: const Icon(Icons.delete)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _user.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            Text(
              "Usuario: ${_user.username.isEmpty ? 'No registra' : _user.username}",
            ),
            Text("Correo: ${_user.email}"),
            Text("Teléfono: ${_user.phone}"),
          ],
        ),
      ),
    );
  }
}
