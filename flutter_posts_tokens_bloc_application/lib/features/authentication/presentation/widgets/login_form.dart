import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/cubit/password_visibility.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/bloc/auth_bloc.dart';

class AuthLoginForm extends StatefulWidget {
  const AuthLoginForm({super.key});

  @override
  State<AuthLoginForm> createState() => _AuthLoginFormState();
}

class _AuthLoginFormState extends State<AuthLoginForm> {
  final _formKey = GlobalKey<FormState>();
  String _enteredUsername = '';
  String _enteredPassword = '';

  void _submitForm(BuildContext context) {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    _formKey.currentState!.save();
    context.read<AuthBloc>().add(
      LoginUserEvent(username: _enteredUsername, password: _enteredPassword),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthBloc>().state;
    final isLoading = state is AuthLoadingState;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Log In',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    autocorrect: false,
                    maxLength: 10,
                    decoration: InputDecoration(labelText: 'Username'),
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          value.trim().length < 5 ||
                          value.trim().length > 10) {
                        return 'Username must be between 5 and 10 characters';
                      }
                      return null;
                    },
                    onSaved: (newValue) {
                      _enteredUsername = newValue!;
                    },
                  ),
                  BlocBuilder<PasswordVisibility, bool>(
                    builder: (context, isVisible) {
                      return TextFormField(
                        obscureText: !isVisible,
                        autocorrect: false,
                        maxLength: 15,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          suffixIcon: IconButton(
                            icon: Icon(
                              isVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              context
                                  .read<PasswordVisibility>()
                                  .togglePasswordVisibility();
                            },
                          ),
                        ),
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty ||
                              value.trim().length < 5 ||
                              value.trim().length > 15) {
                            return 'Password must be between 5 and 15 characters';
                          }
                          return null;
                        },
                        onSaved: (newValue) {
                          _enteredPassword = newValue!;
                        },
                      );
                    },
                  ),
                  SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: isLoading ? null : () => _submitForm(context),
                    label: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text('login'),
                    icon: Icon(Icons.login),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
