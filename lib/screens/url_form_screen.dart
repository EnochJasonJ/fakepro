import 'package:flutter/material.dart';
import '../widgets/url_input_form.dart';

class UrlFormScreen extends StatelessWidget {
  final String token;
  const UrlFormScreen({super.key, required this.token});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(221, 92, 72, 194),
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Submit Product URL",
          style: TextStyle(color: const Color.fromARGB(221, 92, 72, 194)),
          textAlign: TextAlign.center,
        ),
        backgroundColor: Color.fromARGB(221, 255, 255, 255),
      ),
      body: Padding(padding: const EdgeInsets.all(16.0), child: UrlInputForm(token: token)),
    );
  }
}
