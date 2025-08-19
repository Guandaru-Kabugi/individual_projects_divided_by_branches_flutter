import 'package:simple_signup_login_flutter_bloc_app/domain/entities/user.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';

class SignupUser {
  final AuthRepository authRepository;

  SignupUser({required this.authRepository});

  Future<User> signup(String email, String password){
    return authRepository.signup(email, password);
  }


}