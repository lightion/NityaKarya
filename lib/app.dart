import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_bloc.dart';
import 'package:nitya_karya/features/todos/presentation/bloc/todo_list_event.dart';
import 'features/todos/presentation/screens/todo_home_page.dart';
import 'injection_container.dart' as di;

class NityaKaryaApp extends StatelessWidget {
  NityaKaryaApp({super.key});

  final bloc = di.sl<TodoListBloc>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => bloc..add(const TodoListStarted())),
      ],
      child: MaterialApp(
        title: "NityaKarya",
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: const TodoHomePage(),
      ),
    );
  }
}
