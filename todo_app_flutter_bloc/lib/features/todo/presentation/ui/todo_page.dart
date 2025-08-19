import 'package:flutter/material.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/widgets/create_to_do.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/widgets/search_widget.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/widgets/show_todo.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/widgets/todo_widget.dart';

class TodoPage extends StatelessWidget {
  const TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              children: [
                TodoWidget(),
                CreateTodo(),
                SizedBox(height: 20,),
                SearchAndFilterToDo(),
                ShowTodos(),
                ],
            ),
          ),
        ),
      ),
    );
  }
}