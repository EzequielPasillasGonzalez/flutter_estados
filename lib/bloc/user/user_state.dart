part of 'user_bloc.dart';

@immutable
sealed class UserState {
  final bool existUser;
  final Usuario? user;

  const UserState({this.existUser = false, this.user});
}

class UserInitialState extends UserState {
  const UserInitialState() : super(existUser: false, user: null);
}

class UserSetState extends UserState {
  final Usuario newUser;

  const UserSetState({required this.newUser})
    : super(existUser: true, user: newUser);
}
