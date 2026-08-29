import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user.dart';
import 'add.dart';
import 'detail.dart';

class UserList extends StatefulWidget {
  const UserList({super.key});

  @override
  State<UserList> createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar usuario'),
        content: Text('¿Seguro que deseas eliminar a ${listUser[index].name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              listUser.removeAt(index);
              Navigator.pop(ctx);
              setState(() {});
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
        title: const Text('Mis Usuarios'),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddUser()),
              );

              if (result != null) {
                listUser.add(result);
                setState(() {});
              }
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: listUser.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            leading: CircleAvatar(child: Text('${listUser[index].id}')),
            title: Text(listUser[index].name),
            subtitle: Text(listUser[index].username),
            trailing: const Icon(Icons.chevron_right),

            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailUser(user: listUser[index]),
                ),
              );
              // por si se editó o eliminó en el detalle
              setState(() {});
            },

            onLongPress: () => _confirmDelete(index),
          );
        },
      ),
    );
  }
}
