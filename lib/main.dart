import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(RandomDogApp());
}

class RandomDogApp extends StatefulWidget {
  @override
  _RandomDogAppState createState() => _RandomDogAppState();
}

class _RandomDogAppState extends State<RandomDogApp> {
  String imageUrl = "";

  Future<void> fetchDogImage() async {
    final response =
    await http.get(Uri.parse("https://dog.ceo/api/breeds/image/random"));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        imageUrl = data["message"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchDogImage(); // Load first image on startup
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("🐶 Random Dog Viewer"),
          backgroundColor: Colors.teal,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              imageUrl.isNotEmpty
                  ? Image.network(imageUrl, height: 300)
                  : CircularProgressIndicator(),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: fetchDogImage,
                child: Text("Fetch New Dog 🐾"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
