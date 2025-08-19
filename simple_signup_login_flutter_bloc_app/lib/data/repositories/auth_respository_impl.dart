
import 'package:simple_signup_login_flutter_bloc_app/data/datasources/auth_remote_data_source.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/entities/user.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final Auth0DataSourceImpl auth0DataSource;

  AuthRepositoryImpl({required this.auth0DataSource});

  @override
  Future<User> login(String email, String password) {
    return auth0DataSource.login(email, password);
  }

  @override
  Future<User> signup(String email, String password) {
    return auth0DataSource.signup(email, password);
  }

  @override
  Future<void> logout() {
    return auth0DataSource.logout();
  }
}