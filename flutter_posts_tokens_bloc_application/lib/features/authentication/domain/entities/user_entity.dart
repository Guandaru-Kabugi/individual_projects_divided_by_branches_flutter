import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String name;
  final String username;
  final String email;
  final String role;

  const UserEntity({
    required this.name,
    required this.username,
    required this.email,
    required this.role,
  });

  @override
  
  List<Object?> get props => ['username', 'email'];
}
