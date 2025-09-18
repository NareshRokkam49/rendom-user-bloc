import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_users/repository/user_repo.dart';
import 'package:random_users/screens/home_screen.dart';

import 'bloc/user_bloc/user_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => UserRepository(),
      child: BlocProvider(
        create: (context) => UserBloc(context.read<UserRepository>()),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Random User Employee List',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: const HomeView(),
        ),
      ),
    );
  }
}
