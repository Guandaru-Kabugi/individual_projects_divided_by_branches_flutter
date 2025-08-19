import 'package:flutter/material.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/presentation/ui/post_page.dart';
//import 'package:flutter_posts_tokens_bloc_application/presentation/ui/homepage.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/ui/login.dart';

void authBlocListener(BuildContext context, AuthState state) {
  if (state is AuthErrorState) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
    return;
  } else if (state is AuthRegisteredSuccessfullyState) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Response: ${state.message}')));
    if (!state.message.contains('Time Out') &&
        !state.message.contains('No Internet') &&
        !state.message.contains('Unexpected Error')) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    }
  }
}

void authLoginBlocListener(BuildContext context, AuthState state) {
  if (state is AuthErrorState) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
    return;
  } else if (state is AuthLoginSuccessState) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Login Successful')));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PostPage()),
    );
  }
}
