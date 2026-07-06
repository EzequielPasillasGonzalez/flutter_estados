import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_estados/cubit/usuario_cubit.dart';
import 'package:flutter_estados/models/usuario.dart';

class Pagina1Page extends StatelessWidget {
  const Pagina1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagina1Page')),
      body: _BodyScaffold(),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.abc),
        onPressed: () => Navigator.pushNamed(context, 'pagina2'),
      ),
    );
  }
}

class _BodyScaffold extends StatelessWidget {
  const _BodyScaffold();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UsuarioCubit, UsuarioState>(
      builder: (_, state) {
        if (state is UsuarioActivo) {
          return _InformacionUsuario(usuario: state.usuario);
        }
        return Center(child: const Text('No hay información del usuario'));
      },
    );
  }
}

class _InformacionUsuario extends StatelessWidget {
  final Usuario usuario;
  const _InformacionUsuario({required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'General',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),

          ListTile(title: Text('Nombre: ${usuario.nombre}')),
          ListTile(title: Text('Edad: ${usuario.edad}')),

          const Text(
            'Profesiones',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          ...usuario.profesiones.map(
            (profesion) => ListTile(title: Text(profesion)),
          ),
        ],
      ),
    );
  }
}
