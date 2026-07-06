part of 'usuario_cubit.dart';

@immutable
sealed class UsuarioState {}

final class UsuarioInitial extends UsuarioState {
  final existeUsuario = false;
}

class UsuarioActivo extends UsuarioState {
  final existeUsuario = true;
  final Usuario usuario;
  UsuarioActivo(this.usuario);
}
