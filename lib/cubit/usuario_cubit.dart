import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_estados/models/usuario.dart';
import 'package:meta/meta.dart';

part 'usuario_state.dart';

class UsuarioCubit extends Cubit<UsuarioState> {
  UsuarioCubit() : super(UsuarioInitial());

  void seleccionarUsuario(Usuario value) {
    emit(UsuarioActivo(value));
  }

  void changeEdad(int value) {
    final currentState = state;
    if (currentState is UsuarioActivo) {
      final newUser = currentState.usuario.copyWith(edad: value);
      emit(UsuarioActivo(newUser));
    }
  }

  void addProfesion() {
    final currentState = state;
    if (currentState is UsuarioActivo) {
      final newUser = currentState.usuario.copyWith(
        profesiones: [
          ...currentState.usuario.profesiones,
          'Nueva Profesion ${currentState.usuario.profesiones.length + 1}',
        ],
      );
      emit(UsuarioActivo(newUser));
    }
  }

  void borrarUsuario() {
    emit(UsuarioInitial());
  }
}
