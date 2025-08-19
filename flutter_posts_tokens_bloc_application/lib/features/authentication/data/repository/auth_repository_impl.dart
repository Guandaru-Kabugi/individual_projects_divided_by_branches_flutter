import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/models/user_login_auth_model.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/models/user_signup_auth_model.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/repository/user_auth_repository.dart';

class AuthRepositoryImpl extends UserAuthRepository{
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepositoryImpl({required this.authRemoteDatasource});
  @override
  Future<Map<String, dynamic>> login({required String username, required String password}) {
    final userModel = UserLoginAuthModel(username: username, password: password);
    return authRemoteDatasource.login(userModel);
  }

  @override
  Future<String> signup({required String email, required String password, required String name, required String username, required String role}) {
    final userModel = UserSignupAuthModel(password: password, name: name, username: username, email: email, role: role);
    return authRemoteDatasource.register(userModel);
  }
  @override
  Future<bool> isTokenValid(){
    return authRemoteDatasource.isTokenExpired();
  }
}