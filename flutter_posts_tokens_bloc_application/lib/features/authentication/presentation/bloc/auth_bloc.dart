import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_posts_tokens_bloc_application/core/utilities/storage.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/usecases/check_token_validity.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/usecases/user_login.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/domain/usecases/user_signup.dart';
import 'package:jwt_decoder/jwt_decoder.dart';


part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SecureStorage storage = SecureStorage();
  final UserSignup userSignup;
  final UserLogin userLogin;
  final CheckTokenValidity checkTokenValidity;
   
  AuthBloc(this.userSignup, this.userLogin, this.checkTokenValidity) : super(AuthInitial()) {
    on<RegisterUserEvent>(registerUserEvent);
    on<LoginUserEvent>(loginUserEvent);
    on<AuthCheckStatusEvent>(authCheckStatusEvent);
  }

  FutureOr<void> registerUserEvent(RegisterUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try {
      final message = await userSignup.signup(name: event.name, username: event.username, email: event.email, password: event.password, role: event.role);
      emit(AuthRegisteredSuccessfullyState(message: message));
    } catch (e) {
      emit(AuthErrorState(message: e.toString()));
    }
  }

  

  FutureOr<void> loginUserEvent(LoginUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoadingState());
    try {
      final message = await userLogin.login(username: event.username, password: event.password);
     // print('after calling login: $message');
      final accessToken = message['accessToken'];
      await storage.writeSecureData('accessToken', accessToken);
      final decodedToken = JwtDecoder.decode(accessToken);
      
      final username = decodedToken['sub'];
      emit(AuthLoginSuccessState(message: message, username: username));
    } catch (e) {
      print(e.toString());
      emit(AuthErrorState(message: e.toString()));
    }
  }



  FutureOr<void> authCheckStatusEvent(AuthCheckStatusEvent event, Emitter<AuthState> emit) async {
    final isExpired = await checkTokenValidity.isTokenValid();
    if (isExpired) {
      print('token has expired');
      //emit(AuthErrorState(message: 'Token has EXPIRED'));
      final SecureStorage secureStorage = SecureStorage();
      await secureStorage.deleteSecureData('accessToken');
      emit(AuthCheckStatusState());
    }
  }
}
