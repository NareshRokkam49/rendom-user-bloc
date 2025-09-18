import '../../model/user_model.dart';

abstract class UserEvent {}

class FetchRandomUser extends UserEvent {}

class AddEmployee extends UserEvent {
  final UserModel user;
  AddEmployee(this.user);
}
