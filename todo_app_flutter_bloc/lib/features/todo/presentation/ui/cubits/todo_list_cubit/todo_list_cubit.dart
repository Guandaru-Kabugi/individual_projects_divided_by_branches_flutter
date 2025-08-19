import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app_flutter_bloc/features/todo/data/models/todo_list.dart';
import 'package:todo_app_flutter_bloc/features/todo/domains/entities/todo.dart';

part 'todo_list_state.dart';

class TodoListCubit extends Cubit<TodoListState> {
  TodoListCubit() : super(TodoListState.initial());

  void addToDo(String desc){
    final newTodo = Todo(desc: desc);
    final newTodos = [...state.todo, newTodo];
    emit(state.copyWith(todo: newTodos));
    print(state);
  }

  void editTodo(String id, String newDesc){
    final newTodos = state.todo.map((Todo todo)
    {
      if (todo.id == id) {
        return Todo(id: id, desc: newDesc, completed: todo.completed);
      }
      return todo;
    }).toList();

    emit(state.copyWith(todo: newTodos));
  }

  void toggleTodo(String id){
    final newTodos = state.todo.map((Todo todo){
      if (todo.id == id) {
        return Todo(id: id,desc: todo.desc, completed: todo.completed);
      }
      return todo;
    }).toList();
    emit(state.copyWith(todo: newTodos));
  }

  void removeTodos(Todo todo){
    final newTodos = state.todo.where((Todo t) => t.id != todo.id).toList();
    emit(state.copyWith(todo: newTodos));
  }
}
