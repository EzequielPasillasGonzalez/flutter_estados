import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_estados/models/usuario.dart';
import 'package:meta/meta.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(const UserInitialState()) {
    on<ActivateUser>((event, emit) => emit(UserSetState(newUser: event.user)));
    on<ChangeUserAge>((event, emit) {
      if (!state.existUser) return;

      emit(UserSetState(newUser: state.user!.copyWith(edad: event.age)));
    });
    on<AddUserProfesion>((event, emit) {
      if (!state.existUser) return;
      final List<String> profeciones = [
        ...state.user!.profesiones,
        event.profesion,
      ];
      emit(
        UserSetState(newUser: state.user!.copyWith(profesiones: profeciones)),
      );
    });

    on<ResetState>((event, emit) {
      emit(UserInitialState());
    });
  }
}
