import 'package:simple_signup_login_flutter_bloc_app/domain/entities/user.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository authRepository;

  LoginUser({required this.authRepository});

  Future<User> login(String email, String password){
    return authRepository.login(email, password);
  }

}