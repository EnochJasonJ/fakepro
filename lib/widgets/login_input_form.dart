import 'package:flutter/material.dart';
// import '../services/api_service.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:fakepro/screens/url_form_screen.dart';

class LoginInputForm extends StatefulWidget {
  const LoginInputForm({super.key});
  @override
  _LoginInputFormState createState() => _LoginInputFormState();
}

class _LoginInputFormState extends State<LoginInputForm> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void login() async {
    if (_formKey.currentState!.validate()) {
      final username = _usernameController.text.trim();
      final password = _passwordController.text.trim();

      final response = await http.post(
          Uri.parse('http://172.16.142.216:8000/login'),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({'username': username, 'password': password}));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];
        print(data);
        print('Login with Email: $username | $password');
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => UrlFormScreen(token: token)));
      } else {
        print('Login Failed: ${response.body}');
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Login Failed due. Check your Credentials!")));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color.fromRGBO(0, 0, 0, 1).withOpacity(0.2),
                          blurRadius: 8,
                          offset: Offset(0, 4), // controls position of shadow
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: _usernameController,
                      decoration: InputDecoration(
                        hintText: "User Name",
                        hintStyle: TextStyle(color: Colors.deepPurple),
                        filled: true,
                        fillColor: Colors.white, // White input background
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide.none, // remove border for cleaner look
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      style: TextStyle(color: Colors.black),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter a valid Username';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 8,
                          offset: Offset(0, 4), // controls position of shadow
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: _passwordController,
                      decoration: InputDecoration(
                        hintText: "Password",
                        hintStyle: TextStyle(color: Colors.deepPurple),
                        filled: true,
                        fillColor: Colors.white, // White input background
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide:
                              BorderSide.none, // remove border for cleaner look
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      ),
                      style: TextStyle(color: Colors.black),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter a valid Password';
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  ElevatedButton(onPressed: login, child: Text('Login'))
                ],
              )),
        ),
      ),
    );
  }
}
