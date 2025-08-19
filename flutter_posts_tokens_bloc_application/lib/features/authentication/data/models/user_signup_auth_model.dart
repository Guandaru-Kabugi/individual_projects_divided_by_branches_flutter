import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/entities/user_entity.dart';

class UserSignupAuthModel extends UserEntity {
  final String password;
  const UserSignupAuthModel({
    required this.password,
    required super.name,
    required super.username,
    required super.email,
    required super.role,
  });

  //map to json
  Map<String, dynamic> toJson(){
    return {
      'name': name,
      'username': username,
      'email': email,
      'password': password,
      'role': role,
    };
  }
}
