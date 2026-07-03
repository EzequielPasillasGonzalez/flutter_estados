import 'package:flutter/material.dart';
import 'package:flutter_estados/models/usuario.dart';

class UsuarioService with ChangeNotifier {
  Usuario? _usuario;

  Usuario? get usuario => _usuario;
  bool get existeUsuario => _usuario != null;

  set usuario(Usuario value) {
    _usuario = value;
    notifyListeners();
  }

  set edad(int value) {
    if (_usuario == null) return;
    _usuario!.edad = value;
    notifyListeners();
  }

  set profesion(String value) {
    if (_usuario == null) return;
    _usuario!.profesiones.add(value);
    notifyListeners();
  }

  void removerUsuario() {
    _usuario = null;
    notifyListeners();
  }
}
