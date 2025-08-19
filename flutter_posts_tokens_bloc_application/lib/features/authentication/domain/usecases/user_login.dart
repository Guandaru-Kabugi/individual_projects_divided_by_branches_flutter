import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/repository/user_auth_repository.dart';

class UserLogin {

final UserAuthRepository userAuthRepository;

  UserLogin({required this.userAuthRepository});
Future<Map<String, dynamic>> login ({
  required String username,
  required String password,
}){
  return userAuthRepository.login(username: username, password: password);
}

}