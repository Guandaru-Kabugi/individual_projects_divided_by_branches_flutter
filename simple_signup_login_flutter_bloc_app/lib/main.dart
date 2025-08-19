import 'package:flutter/material.dart';
//import 'package:simple_signup_login_flutter_bloc_app/presentation/pages/login_page.dart';
import 'package:simple_signup_login_flutter_bloc_app/injection_container.dart' as di;
import 'package:simple_signup_login_flutter_bloc_app/presentation/ui/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth0 Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LoginPage(),
    );
  }
}