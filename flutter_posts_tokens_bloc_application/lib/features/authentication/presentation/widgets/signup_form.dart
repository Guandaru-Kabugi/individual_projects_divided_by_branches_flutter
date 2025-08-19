import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_posts_tokens_bloc_application/features/authentication/presentation/bloc/auth_bloc.dart';

class AuthSignUpForm extends StatefulWidget {
  const AuthSignUpForm({super.key});

  @override
  State<AuthSignUpForm> createState() => _AuthSignUpFormState();
}

class _AuthSignUpFormState extends State<AuthSignUpForm> {
  final _formKey = GlobalKey<FormState>();
  String _enteredName = '';
  String _enteredEmail = '';
  String _enteredUsername = '';
  String _enteredPassword = '';
  String _enteredRole = '';

  //save form
  void _submitForm(BuildContext context) {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      //print('Form is not valid: $isValid');
      return;
    }
    _formKey.currentState!.save();
    //print('Form is valid: $isValid');
    context.read<AuthBloc>().add(
      RegisterUserEvent(
        name: _enteredName,
        username: _enteredUsername,
        email: _enteredEmail,
        password: _enteredPassword,
        role: _enteredRole,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthBloc>().state;
    final isLoading = state is AuthLoadingState;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Sign Up',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    //name
                    TextFormField(
                      autocorrect: false,
                      maxLength: 100,
                      decoration: InputDecoration(labelText: 'Full Name'),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length < 5 ||
                            value.trim().length > 100) {
                          return 'Name must be between 5 and 100 characters';
                        }
                        return null;
                      },
                      onSaved: (newValue) {
                        _enteredName = newValue!;
                      },
                    ),
                    //username
                    TextFormField(
                      autocorrect: false,
                      maxLength: 100,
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

                    //email
                    TextFormField(
                      autocorrect: false,
                      maxLength: 100,
                      decoration: InputDecoration(labelText: 'Email'),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            value.trim().length < 5 ||
                            value.trim().length > 100) {
                          return 'Email must be between 5 and 100 characters';
                        }
                        return null;
                      },
                      keyboardType: TextInputType.emailAddress,
                      onSaved: (newValue) {
                        _enteredEmail = newValue!;
                      },
                    ),
                    //role
                    TextFormField(
                      autocorrect: false,
                      maxLength: 100,
                      decoration: InputDecoration(labelText: 'Role'),
                      validator: (value) {
                        final r = value?.toUpperCase();
                        if (r == null ||
                            r.isEmpty ||
                            r != 'USER' && r != 'ADMIN') {
                          return 'Role either be ADMIN or USER';
                        }
                        return null;
                      },
                      onSaved: (newValue) {
                        _enteredRole = newValue!;
                      },
                    ),

                    //password
                    TextFormField(
                      autocorrect: false,
                      maxLength: 100,
                      decoration: InputDecoration(labelText: 'Password'),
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
                    ),

                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.teal,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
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
                          : Text('signup'),

                      icon: Icon(Icons.app_registration),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
