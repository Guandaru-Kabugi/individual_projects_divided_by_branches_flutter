import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/active_cubit/active_cubit_cubit.dart';

class TodoWidget extends StatelessWidget {
  const TodoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Todo', style: TextStyle(fontSize: 40)),
        BlocBuilder<ActiveCubitCubit, ActiveCubitState>(
          builder: (context, state) {
            return Text(
              '${state.activeTodoCount} items left',
              style: TextStyle(fontSize: 20, color: Colors.red),
            );
          },
        ),
      ],
    );
  }
}
