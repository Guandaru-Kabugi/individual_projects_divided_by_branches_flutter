import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/filtered_todos_cubit/filtered_todos_cubit.dart';

class ShowTodos extends StatelessWidget {
  const ShowTodos({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<FilteredTodosCubit>().state.filteredTodos;

    return ListView.separated(
      primary: false,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Dismissible(
          key: ValueKey(todos[index].id),
          child: Text(todos[index].desc, 
          style: TextStyle(fontSize: 20)));
      },
      separatorBuilder: (contxt, index) {
        return Divider(color: Colors.grey);
      },
      itemCount: todos.length,
    );
  }
}
