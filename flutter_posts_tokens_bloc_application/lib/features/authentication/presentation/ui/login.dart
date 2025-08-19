import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/listeners/auth_listener.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/widgets/login_form.dart';
import 'package:flutter_posts_tokens_bloc_application/homepage.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // custom back icon
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => HomePage()),
              (route) => false, // removes all previous routes
            );
          },
        ),
        title: const Text('Login', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        builder: (context, state) => AuthLoginForm(),
        listener: authLoginBlocListener,
      ),
    );
  }
}
