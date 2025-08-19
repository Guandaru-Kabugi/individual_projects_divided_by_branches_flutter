import 'package:flutter/material.dart';
import 'package:flutter_posts_tokens_bloc_application/core/utilities/storage.dart';
import 'package:flutter_posts_tokens_bloc_application/features/posts/presentation/bloc_posts/posts_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/ui/login.dart';

void postListener(BuildContext context, PostsState state){
  if (state is PostAuthExpiredState) {
    print('PostAuthExpiredState detected - handling token expiry'); //check if we are reaching here
    final SecureStorage storage = SecureStorage(); //help delete the token
    storage.deleteSecureData('accessToken');
    Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (ctx) => LoginPage()), (route) => false);
  }
}