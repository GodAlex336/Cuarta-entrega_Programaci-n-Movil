import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/user.dart';

class AddUser extends StatefulWidget {
  final User? editUser; // si viene con valor, estamos editando

  const AddUser({super.key, this.editUser});

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  final _name = TextEditingController();
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool get isEditing => widget.editUser != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _name.text = widget.editUser!.name;
      _username.text = widget.editUser!.username;
      _email.text = widget.editUser!.email;
      _phone.text = widget.editUser!.phone;
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _username.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? "Editar Usuario" : "Agregar Usuario"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: "Nombre"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "El nombre es obligatorio";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _username,
                decoration: const InputDecoration(labelText: "Usuario"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "El usuario es obligatorio";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: "Correo"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "El correo es obligatorio";
                  }
                  return null;
                },
              ),

              TextFormField(
                controller: _phone,
                decoration: const InputDecoration(
                  labelText: "Teléfono (Opcional)",
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }

                  User user = User(
                    id: isEditing ? widget.editUser!.id : listUser.length + 1,
                    name: _name.text,
                    username: _username.text,
                    email: _email.text,
                    phone: _phone.text,
                    // si estamos editando, conservamos los datos que ya tenía
                    address: isEditing
                        ? widget.editUser!.address
                        : Address(
                            street: "",
                            suite: "",
                            city: "",
                            zipcode: "",
                            geo: Geo(lat: "", lng: ""),
                          ),
                    website: isEditing ? widget.editUser!.website : "",
                    company: isEditing
                        ? widget.editUser!.company
                        : Company(name: "", catchPhrase: "", bs: ""),
                  );

                  Navigator.pop(context, user);
                },
                child: Text(isEditing ? "Actualizar" : "Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
