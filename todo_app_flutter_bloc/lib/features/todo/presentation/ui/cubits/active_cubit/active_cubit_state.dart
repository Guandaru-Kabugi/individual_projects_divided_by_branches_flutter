

part of 'active_cubit_cubit.dart';

class ActiveCubitState extends Equatable {
  final int activeTodoCount;
  const ActiveCubitState({
    required this.activeTodoCount,
  });

  factory ActiveCubitState.initial(){
    return ActiveCubitState(activeTodoCount: 0);
  }

  ActiveCubitState copyWith({
    int? activeTodoCount,
  }) {
    return ActiveCubitState(
      activeTodoCount: activeTodoCount ?? this.activeTodoCount,
    );
  }

  @override
  String toString() => 'ActiveCubitState(activeTodoCount: $activeTodoCount)';

  @override
  List<Object> get props => [activeTodoCount];
}
