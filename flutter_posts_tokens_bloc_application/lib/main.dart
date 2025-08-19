import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/cubit/password_visibility.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/usecases/check_token_validity.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/data/datasources/post_remote_datasource.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/data/repository/auth_repository_impl.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/data/repository/post_repository_impl.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/domain/usecases/posts.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/usecases/user_login.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/usecases/user_signup.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/presentation/bloc_posts/posts_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/homepage.dart';
//import 'package:flutter_posts_tokens_bloc_application/presentation/ui/signup.dart';

void main() async {
  final authRepository = AuthRepositoryImpl(
    authRemoteDatasource: AuthRemoteDatasource(),
  );
  final postRepository = PostRepositoryImpl(
    postRemoteDatasource: PostRemoteDatasource(),
  );
  final posts = Posts(postRepository: postRepository);
  final userSignup = UserSignup(userAuthRepository: authRepository);
  final login = UserLogin(userAuthRepository: authRepository);
  final checkValidity = CheckTokenValidity(userAuthRepository: authRepository);

  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(userSignup, login, checkValidity),
        ),
        BlocProvider<PostsBloc>(create: (context) => PostsBloc(posts)),
        BlocProvider<PasswordVisibility>(
          create: (context) => PasswordVisibility(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}
