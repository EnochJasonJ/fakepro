import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static Future<bool> submitUrl(String productUrl, String token) async {
    final url = Uri.parse('http://172.16.142.216:8000/postURL');
    final response = await http.post(
      url,
      headers: {'Content-type': 'application/json','Authorization': 'Token $token'},
      body: jsonEncode({'Product_URL': productUrl}),
    );

    if (response.statusCode == 201) {
      print('Success: ${jsonDecode(response.body)}');
      return true;
    } else {
      print('Error: ${response.body}');
      return false;
    }
  }

  static Future<bool> deleteURL(int id) async {
    final url = Uri.parse('http://172.16.142.216:8000/postURL/$id/delete/');
    final response = await http.delete(url);
    print('Delete Status Code: ${response.statusCode}');
    print('Delete Response Body: ${response.body}');
    return response.statusCode == 204;
  }
}

class DataScreen extends StatefulWidget {
  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen> {
  List<dynamic> data = [];

  Future<void> fetchData() async {
    final url = Uri.parse('http://172.16.142.216:8000/scrape/');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final decode = jsonDecode(response.body);
      print(decode);
      setState(() {
        data = decode;
      });
    } else {
      print('Failed to load data');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("Backend Data"),
        ),
      ),
      body: data.isEmpty
          ? Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return ListTile(
                  
                  title: Text(
                    item['Product_URL'],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text("ID: ${item['id']}"),
                );
              }),
    );
  }
}
