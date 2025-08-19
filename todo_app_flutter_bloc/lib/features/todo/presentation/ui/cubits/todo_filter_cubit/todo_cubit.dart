import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../domains/entities/todo.dart';

part 'todo_state.dart';

class TodoCubit extends Cubit<TodoFilterState> {
  TodoCubit() : super(TodoFilterState.initial());

  void changeFilter(Filter newFilter){
    emit(state.copyWith(filter: newFilter));
  }
}
