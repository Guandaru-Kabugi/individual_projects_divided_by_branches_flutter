import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app_flutter_bloc/features/todo/domains/entities/todo.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_filter_cubit/todo_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_list_cubit/todo_list_cubit.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_search_cubit/todo_search_cubit.dart';

part 'filtered_todos_state.dart';

class FilteredTodosCubit extends Cubit<FilteredTodosState> {
  late final StreamSubscription todoFilterStreamSubscription;
  late final StreamSubscription todoSearchStreamSubscription;
  late final StreamSubscription todoListStreamSubscription;
  final TodoCubit todoCubit;
  final List<Todo> initialTodos;
  final TodoSearchCubit todoSearchCubit;
  final TodoListCubit todoListCubit;
  FilteredTodosCubit({required this.initialTodos,  required this.todoCubit, required this.todoSearchCubit, required this.todoListCubit}) : super(FilteredTodosState(filteredTodos: initialTodos)){
    todoFilterStreamSubscription = todoCubit.stream.listen((TodoFilterState todoFilterState) {
      setFilteredState();
    });
    todoSearchStreamSubscription = todoSearchCubit.stream.listen((TodoSearchState todoSearchState) {
      setFilteredState();
    });
    todoListStreamSubscription = todoListCubit.stream.listen((TodoListState todoListState) {
      setFilteredState();
    });
  }
  void setFilteredState(){
    List<Todo> filteredTodos;
    switch (todoCubit.state.filter) {
      case Filter.active:
        filteredTodos = todoListCubit.state.todo.where((Todo todo) => !todo.completed).toList();
        break;
      case Filter.completed:
        filteredTodos = todoListCubit.state.todo.where((Todo todo) => todo.completed).toList();
        break;
      case Filter.all:
      filteredTodos = todoListCubit.state.todo;
      break;
    }
    if (todoSearchCubit.state.searchTerm.isNotEmpty) {
      filteredTodos = filteredTodos.where((Todo todo) => todo.desc.toLowerCase().contains(todoSearchCubit.state.searchTerm)).toList();
    }
    emit(state.copyWith(filteredTodos: filteredTodos));
  }
  @override
  Future<void> close() {
    todoFilterStreamSubscription.cancel();
    todoSearchStreamSubscription.cancel();
    todoListStreamSubscription.cancel();
    return super.close();
  }
}
