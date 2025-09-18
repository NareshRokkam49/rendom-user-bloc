import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/user_bloc/user_bloc.dart';
import '../bloc/user_bloc/user_event.dart';
import '../bloc/user_bloc/user_state.dart';
import '../widgets/action_buttons.dart';
import '../widgets/current_user_card.dart';
import '../widgets/employee_list.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(title: const Text("Random User Employee List")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            if (state is UserInitial) {
              return Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () =>
                      context.read<UserBloc>().add(FetchRandomUser()),
                  child: const Text(
                    "Fetch First User",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              );
            } else if (state is UserLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is UserLoaded) {
              return Column(
                children: [
                  CurrentUserCard(user: state.user, height: screenHeight * 0.6),
                  const SizedBox(height: 10),
                  ActionButtons(
                    onFetch: () =>
                        context.read<UserBloc>().add(FetchRandomUser()),
                    onAdd: () =>
                        context.read<UserBloc>().add(AddEmployee(state.user)),
                  ),
                  const SizedBox(height: 10),
                  Expanded(child: EmployeeList(employees: state.employees)),
                ],
              );
            } else if (state is UserError) {
              return Center(child: Text("Error: ${state.message}"));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
