import 'package:auth0_flutter/auth0_flutter.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/entities/user.dart';

abstract class Auth0DataSource {
  Future<User> login(String email, String password);
  Future<User> signup(String email, String password);
  Future<void> logout();
}

class Auth0DataSourceImpl implements Auth0DataSource {
  final Auth0 auth0;

  Auth0DataSourceImpl({required this.auth0});

  @override
  Future<User> login(String email, String password) async {
    try {
      final credentials = await auth0.webAuthentication(scheme: 'demo').login(
        parameters: {
          'username': email,
          'password': password,
        },
      );
      
      // Extract user info from credentials
      final userProfile = credentials.user;
      return User(
        email: userProfile.email ?? email,
        password: '', // Don't store password
      );
    } catch (e) {
      throw Exception('Login failed: ${e.toString()}');
    }
  }

  @override
  Future<User> signup(String email, String password) async {
    try {
      final credentials = await auth0.webAuthentication(scheme: 'demo').login(
        parameters: {
          'username': email,
          'password': password,
          'screen_hint': 'signup',
        },
      );
      
      final userProfile = credentials.user;
      return User(
        email: userProfile.email ?? email,
        password: '', // Don't store password
      );
    } catch (e) {
      throw Exception('Signup failed: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await auth0.webAuthentication(scheme: 'demo').logout();
    } catch (e) {
      throw Exception('Logout failed: ${e.toString()}');
    }
  }
}