import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_estados/bloc/user/user_bloc.dart';
import 'package:flutter_estados/models/usuario.dart';

class Pagina2Page extends StatelessWidget {
  const Pagina2Page({super.key});

  @override
  Widget build(BuildContext context) {
    final UserState userState = context.watch<UserBloc>().state;
    final UserBloc userBloc = context.read<UserBloc>();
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
                userBloc.add(ActivateUser(user: user));
              },
              color: Colors.blue,
              child: const Text(
                'Establecer Usuario',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userBloc.add(ChangeUserAge(age: 20));
              },
              color: Colors.blue,
              child: const Text(
                'Cambiar Edad',
                style: TextStyle(color: Colors.white),
              ),
            ),

            MaterialButton(
              onPressed: () {
                userBloc.add(
                  AddUserProfesion(
                    profesion: '${userState.user?.profesiones.length ?? 0 + 1}',
                  ),
                );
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
