import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/repository/user_auth_repository.dart';

class CheckTokenValidity {

  final UserAuthRepository userAuthRepository;

  CheckTokenValidity({required this.userAuthRepository});
  Future<bool> isTokenValid(){
    return userAuthRepository.isTokenValid();
  }
}