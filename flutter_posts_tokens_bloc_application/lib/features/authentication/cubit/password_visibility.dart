import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordVisibility extends Cubit<bool>{
  PasswordVisibility() : super(false);

  void togglePasswordVisibility() => emit(!state);
}