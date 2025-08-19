

part of 'todo_list_cubit.dart';

class TodoListState extends Equatable {
  final List<Todo> todo;
  const TodoListState({
    required this.todo,
  });

  factory TodoListState.initial(){
    return TodoListState(todo: todos);
  }

  TodoListState copyWith({
    List<Todo>? todo,
  }) {
    return TodoListState(
      todo: todo ?? this.todo,
    );
  }

  @override
  String toString() => 'TodoListState(todo: $todo)';

  @override
  List<Object> get props => [todo];
}
