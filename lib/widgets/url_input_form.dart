import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class UrlInputForm extends StatefulWidget {
  final String token;
  const UrlInputForm({super.key, required this.token});

  @override
  _UrlInputFormState createState() => _UrlInputFormState();
}

class _UrlInputFormState extends State<UrlInputForm> {
  List<dynamic> data = [];
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _UrlController = TextEditingController();

  Future<void> fetchData() async {
    final url = Uri.parse('http://172.16.142.216:8000/scrape/');
    final response = await http.get(
      url,
      headers: {'Authorization': 'Token ${widget.token}'},
    );
    if (response.statusCode == 200) {
      final decode = jsonDecode(response.body);
      setState(() {
        data = decode;
      });
    } else {
      print('Failed to load data');
    }
  }

  void handleSubmit() async {
    final url = _UrlController.text;
    final success = await ApiService.submitUrl(url, widget.token);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(success ? "Submitted Successfully" : "Submission Failed"),
    ));

    if (success) {
      _UrlController.clear();
      fetchData();
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _UrlController,
                    decoration: InputDecoration(
                      label: Center(
                        child: Text(
                          "Enter URL",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter a URL";
                      }
                      return null;
                    },
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: CircleBorder(),
                    padding: EdgeInsets.all(15),
                    elevation: 5,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      handleSubmit();
                    }
                  },
                  child: Icon(Icons.search, color: Colors.black),
                ),
              ],
            ),
            SizedBox(height: 30),
            Divider(color: Colors.grey),
            Text(
              "Results",
              style: GoogleFonts.poppins(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 10),
            Expanded(
              child: data.isEmpty
                  ? Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final item = data[index];
                        return Card(
                          color: Color.fromARGB(221, 241, 239, 250),
                          margin: EdgeInsets.symmetric(vertical: 10),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    image: DecorationImage(
                                      image: NetworkImage(item['image'] ?? ''),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['title'] ?? 'No Title',
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        item['description'] ?? 'No Description',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.grey[800],
                                        ),
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        item['Product_URL'] ?? '',
                                        style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 12,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete,
                                      color: Colors.red[800]),
                                  onPressed: () async {
                                    final confirmed = await showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text("Confirm Deletion"),
                                        content:
                                            Text("Are you sure to delete?"),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                            child: Text("Cancel"),
                                          ),
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                            child: Text("Delete"),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (confirmed == true) {
                                      final deleted =
                                          await ApiService.deleteURL(
                                              item['id']);
                                      if (deleted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(
                                                  "Deleted Successfully!")),
                                        );
                                        fetchData();
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content:
                                                  Text("Failed to delete")),
                                        );
                                      }
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
