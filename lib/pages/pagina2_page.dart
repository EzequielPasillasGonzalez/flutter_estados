import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_estados/cubit/usuario_cubit.dart';
import 'package:flutter_estados/models/usuario.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final UsuarioCubit usaurioCubit = context.read<UsuarioCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Pagina2Page')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            MaterialButton(
              onPressed: () {
                final user = Usuario(
                  nombre: 'Cheke',
                  edad: 25,
                  profesiones: ['Ingeniero'],
                );
                usaurioCubit.seleccionarUsuario(user);
              },
              color: Colors.blue,
              child: const Text(
                'Establecer Usuario',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                usaurioCubit.changeEdad(20);
              },
              color: Colors.blue,
              child: const Text(
                'Cambiar Edad',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                usaurioCubit.addProfesion();
              },
              color: Colors.blue,
              child: const Text(
                'Añadir Profesion',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
