import 'package:get_it/get_it.dart';
import 'package:auth0_flutter/auth0_flutter.dart';
import 'package:simple_signup_login_flutter_bloc_app/data/datasources/auth_remote_data_source.dart';
import 'package:simple_signup_login_flutter_bloc_app/data/repositories/auth_respository_impl.dart';
// import 'package:simple_signup_login_flutter_bloc_app/data/datasources/auth0_data_source.dart';
// import 'package:simple_signup_login_flutter_bloc_app/data/repositories/auth_repository_impl.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/repositories/auth_repository.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/usecases/login_user.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/usecases/signup_user.dart';
import 'package:simple_signup_login_flutter_bloc_app/domain/usecases/logout_user.dart';
import 'package:simple_signup_login_flutter_bloc_app/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton<Auth0>(() => Auth0(
    'YOUR_AUTH0_DOMAIN', // Replace with your Auth0 domain
    'YOUR_AUTH0_CLIENT_ID', // Replace with your Auth0 client ID
  ));

  // Data sources
  sl.registerLazySingleton<Auth0DataSourceImpl>(
    () => Auth0DataSourceImpl(auth0: sl()),
  );

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(auth0DataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => LoginUser(authRepository: sl()));
  sl.registerLazySingleton(() => SignupUser(authRepository: sl()));
  sl.registerLazySingleton(() => LogoutUser(authRepository: sl()));

  // Bloc
  sl.registerFactory(() => AuthBloc(
    loginUser: sl(),
    signupUser: sl(),
    logoutUser: sl(),
  ));
}