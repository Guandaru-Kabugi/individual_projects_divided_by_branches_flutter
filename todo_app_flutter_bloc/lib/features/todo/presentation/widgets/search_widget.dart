import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_flutter_bloc/features/todo/domains/entities/todo.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_filter_cubit/todo_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_search_cubit/todo_search_cubit.dart';

class SearchAndFilterToDo extends StatelessWidget {
  const SearchAndFilterToDo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            labelText: 'Search Todos...',
            border: InputBorder.none,
            filled: true,
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (String? value) {
            if (value != null) {
              context.read<TodoSearchCubit>().setSearchTerm(value);
            }
          },
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            filterButton(context, Filter.all),
            filterButton(context, Filter.active),
            filterButton(context, Filter.completed),
          ],
        ),
      ],
    );
  }

  Widget filterButton(BuildContext context, Filter filter) {
    return TextButton(
      onPressed: () {
        context.read<TodoCubit>().changeFilter(filter);
      },
      child: Text(
        filter == Filter.all
            ? 'All'
            : filter == Filter.active
            ? 'Active'
            : 'Completed',
        style: TextStyle(fontSize: 18, color: textColor(context, filter)),
      ),
    );
  }

  Color textColor(BuildContext context, Filter filter) {
    final currentFilter = context.watch<TodoCubit>().state.filter;
    return currentFilter == filter ? Colors.blue : Colors.grey;
  }
}
