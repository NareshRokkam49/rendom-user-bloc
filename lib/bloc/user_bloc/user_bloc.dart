import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/user_model.dart';
import '../../repository/user_repo.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository repository;
  final List<UserModel> _employeeList = [];

  UserBloc(this.repository) : super(UserInitial()) {
    on<FetchRandomUser>((event, emit) async {
      emit(UserLoading());
      try {
        final user = await repository.fetchRandomUser();
        emit(UserLoaded(user: user, employees: _employeeList));
      } catch (e) {
        emit(UserError(e.toString()));
      }
    });

    on<AddEmployee>((event, emit) {
      if (!_employeeList.contains(event.user)) {
        _employeeList.add(event.user);
      }
      emit(UserLoaded(user: event.user, employees: _employeeList));
    });
  }
}

