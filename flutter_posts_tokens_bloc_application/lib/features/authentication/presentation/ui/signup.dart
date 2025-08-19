import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/listeners/auth_listener.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/widgets/signup_form.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Signup', style: TextStyle(color: Colors.white)),
        backgroundColor:Colors.deepPurple,
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        builder:(context, state) => AuthSignUpForm(), 
        listener: authBlocListener),
    );
  }
}