import 'package:flutter/material.dart';
import 'package:fakepro/widgets/login_input_form.dart';
// import 'package:fakepro/screens/url_form_screen.dart';


class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(221, 92, 72, 194),
        title: Center(child: Text("Login",style: TextStyle(color: Colors.white),),)
      ),
      body: Padding(padding: EdgeInsets.all(15) ,child: LoginInputForm() ,),
    );
  }
}
