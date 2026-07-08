part of 'user_bloc.dart';

@immutable
sealed class UserEvent {}

class ActivateUser extends UserEvent {
  final Usuario user;

  ActivateUser({required this.user});
}

class ChangeUserAge extends UserEvent {
  final int age;

  ChangeUserAge({required this.age});
}

class AddUserProfesion extends UserEvent {
  final String profesion;

  AddUserProfesion({required this.profesion});
}

class ResetState extends UserEvent {}
