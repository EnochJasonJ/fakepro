import 'package:flutter/material.dart';
// import 'screens/url_form_screen.dart';
// import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fake Product Detector',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: RegisterScreen(),
      // home: UrlFormScreen(),
    );
  }
}
