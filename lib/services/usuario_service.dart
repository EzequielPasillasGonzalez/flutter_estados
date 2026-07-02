import 'dart:async';

import 'package:flutter_estados/models/usuario.dart';

class _UsuarioService {
  Usuario? _usuario;

  final StreamController<Usuario> _usuarioStreamController =
      StreamController<
        Usuario
      >.broadcast(); // Broadcast permite que varios widgets puedan escuchar el stream

  Usuario? get usuario => _usuario;

  bool get existeUsuario => (_usuario != null) ? true : false;

  Stream<Usuario> get usuarioStream => _usuarioStreamController.stream;

  set usuario(Usuario usuario) {
    _usuario = usuario;
    _addUsuarioToController(usuario);
  }

  void cambiarEdad(int value) {
    if (_usuario == null) return;
    _usuario!.edad = value;
    _addUsuarioToController(_usuario!);
  }

  void addProfesion(String value) {
    if (_usuario == null) return;
    _usuario!.profesiones.add(value);
    _addUsuarioToController(_usuario!);
  }

  void _addUsuarioToController(Usuario usuario) {
    _usuarioStreamController.add(usuario);
  }

  void dispose() {
    _usuarioStreamController.close();
  }
}

final usuarioService = _UsuarioService();
