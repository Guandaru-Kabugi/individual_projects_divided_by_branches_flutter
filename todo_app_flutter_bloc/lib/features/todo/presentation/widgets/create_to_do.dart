import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_list_cubit/todo_list_cubit.dart';

class CreateTodo extends StatefulWidget {
  const CreateTodo({super.key});

  @override
  State<CreateTodo> createState() => _CreateTodoState();
}

class _CreateTodoState extends State<CreateTodo> {
  final TextEditingController newTodoController = TextEditingController();

  @override
  void dispose() {
    newTodoController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: newTodoController,
      decoration: InputDecoration(
        labelText: 'Create To do'
      ),
      onSubmitted: (String? value) {
        if (value != null && value.trim().isNotEmpty) {
          context.read<TodoListCubit>().addToDo(value);
          newTodoController.clear();
        }
      },
    );
  }
}