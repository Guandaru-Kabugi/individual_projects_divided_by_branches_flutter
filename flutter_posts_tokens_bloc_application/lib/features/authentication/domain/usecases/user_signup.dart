import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/repository/user_auth_repository.dart';

class UserSignup {
  final UserAuthRepository userAuthRepository;

  UserSignup({required this.userAuthRepository});

  Future<String> signup({
    required String name,
    required String username,
    required String email,
    required String password,
    required String role,
  }) {
    return userAuthRepository.signup(email: email, password: password, name: name, username: username, role: role);
  }
}
