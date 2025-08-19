part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoadingState extends AuthState {
  const AuthLoadingState();
}

class AuthRegisteredSuccessfullyState extends AuthState{
  final String message;

  const AuthRegisteredSuccessfullyState({required this.message});
  @override
  List<Object> get props => [message];
}

class AuthErrorState extends AuthState{
  final String message;

  const AuthErrorState({required this.message});
  @override
  List<Object> get props => [message];

}

class AuthLoginSuccessState extends AuthState{
  final Map<String, dynamic> message;
  final String username;

  const AuthLoginSuccessState({required this.username, required this.message});
   @override
  List<Object> get props => [message, username];
}
class AuthCheckStatusState extends AuthState{
  const AuthCheckStatusState();
}