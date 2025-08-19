part of 'todo_cubit.dart';

// sealed class TodoState extends Equatable {
//   const TodoState();

//   @override
//   List<Object> get props => [];
// }

// final class TodoInitial extends TodoState {}

class TodoFilterState extends Equatable {
  final Filter filter;

  const TodoFilterState({required this.filter});
  
  @override
  List<Object> get props => [filter];

  factory TodoFilterState.initial(){
    return TodoFilterState(filter: Filter.all);
  }


  @override
  String toString() => 'TodoFilterState(filter: $filter)';

  TodoFilterState copyWith({
    Filter? filter,
  }) {
    return TodoFilterState(
      filter: filter ?? this.filter,
    );
  }
}
