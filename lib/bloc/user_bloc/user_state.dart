import '../../model/user_model.dart';

abstract class UserState {}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final UserModel user;
  final List<UserModel> employees;

  UserLoaded({required this.user, required this.employees});
}

class UserError extends UserState {
  final String message;
  UserError(this.message);
}
