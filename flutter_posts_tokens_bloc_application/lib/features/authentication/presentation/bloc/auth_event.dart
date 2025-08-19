part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class RegisterUserEvent extends AuthEvent {
  final String name;
  final String username;
  final String email;
  final String password;
  final String role;

  const RegisterUserEvent({required this.name, required this.username, required this.email, required this.password, required this.role});

  @override
  List<Object> get props => [username, email];
}
class LoginUserEvent extends AuthEvent{
  final String username;
  final String password;

  const LoginUserEvent({required this.username, required this.password});
  @override
  List<Object> get props => [username];
}
class AuthCheckStatusEvent extends AuthEvent{
  const AuthCheckStatusEvent();
}