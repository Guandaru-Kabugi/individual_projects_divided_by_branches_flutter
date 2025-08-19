import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/active_cubit/active_cubit_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/filtered_todos_cubit/filtered_todos_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_filter_cubit/todo_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_list_cubit/todo_list_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_search_cubit/todo_search_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodoCubit>(
          create: (context) => TodoCubit(),
        ),
        BlocProvider<TodoSearchCubit>(
          create: (context) => TodoSearchCubit(),
        ),
        BlocProvider<TodoListCubit>(
          create: (context) => TodoListCubit(),
        ),
        BlocProvider<ActiveCubitCubit>(
          create: (context) => ActiveCubitCubit(
            initialActiveTodoCount: context.read<TodoListCubit>().state.todo.length,
            todoListCubit: BlocProvider.of<TodoListCubit>(context)
          ),
        ),
        BlocProvider<FilteredTodosCubit>(
          create: (context) => FilteredTodosCubit(
            initialTodos: context.read<TodoListCubit>().state.todo,
            todoCubit: BlocProvider.of<TodoCubit>(context),
            todoListCubit: BlocProvider.of<TodoListCubit>(context),
            todoSearchCubit: BlocProvider.of<TodoSearchCubit>(context)
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const TodoPage(),
      ),
    );
  }
}
