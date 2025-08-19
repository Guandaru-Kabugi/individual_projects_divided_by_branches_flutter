import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app_flutter_bloc/features/todo/domains/entities/todo.dart';
import 'package:todo_app_flutter_bloc/features/todo/presentation/ui/cubits/todo_list_cubit/todo_list_cubit.dart';

part 'active_cubit_state.dart';

class ActiveCubitCubit extends Cubit<ActiveCubitState> {
  late final StreamSubscription todoListSubscription;
  final int initialActiveTodoCount;
  final TodoListCubit todoListCubit;
  ActiveCubitCubit({required this.initialActiveTodoCount,required this.todoListCubit}) : super(ActiveCubitState(activeTodoCount: initialActiveTodoCount)){
    todoListSubscription = todoListCubit.stream.listen((TodoListState todoListState){
      print('TodoListState: $todoListState');
      final int currentActiveTodoCount = todoListState.todo.where((Todo todo) => !todo.completed).toList().length;
      emit(state.copyWith(activeTodoCount: currentActiveTodoCount));
    });
  }
  @override
  Future<void> close() {
    todoListSubscription.cancel();
    return super.close();
  }
}
