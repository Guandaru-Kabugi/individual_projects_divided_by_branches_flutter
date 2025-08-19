import 'package:simple_signup_login_flutter_bloc_app/domain/entities/user.dart';

abstract class AuthRepository {
  // Future<User> login(String email, String password);
  Future<String> signup({required String email, required String password});
  Future<void> logout();
}