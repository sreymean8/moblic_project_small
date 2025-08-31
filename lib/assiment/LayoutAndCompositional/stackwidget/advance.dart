
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp( MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('Advanced Stack Example')),
      body: AdvancedStackExample(),
    ),
  ));
}

class Photo {
  final String downloadUrl;
  final String author;
  Photo({required this.downloadUrl, required this.author});
  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(downloadUrl: json['download_url'], author: json['author']);
  }
}

Future<Photo> fetchPhoto() async {
  final response = await http.get(Uri.parse('https://picsum.photos/id/10/info'));
  if (response.statusCode == 200) {
    return Photo.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to load photo');
  }
}

class AdvancedStackExample extends StatefulWidget {
  const AdvancedStackExample({super.key});

  @override
  State<AdvancedStackExample> createState() => _AdvancedStackExampleState();
}

class _AdvancedStackExampleState extends State<AdvancedStackExample> {
  late Future<Photo> futurePhoto;

  @override
  void initState() {
    super.initState();
    futurePhoto = fetchPhoto();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FutureBuilder<Photo>(
        future: futurePhoto,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          } else if (snapshot.hasError) {
            return Text('Error: ${snapshot.error}');
          } else if (snapshot.hasData) {
            final photo = snapshot.data!;
            return Card(
              elevation: 8,
              clipBehavior: Clip.antiAlias,
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Image.network(
                    photo.downloadUrl,
                    fit: BoxFit.cover,
                    width: 300,
                    height: 200,
                  ),
                  Container(
                    width: 300,
                    height: 200,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black54, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 10.0, horizontal: 20.0),
                    child: Text(
                      'Photo by ${photo.author}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        shadows: [
                          Shadow(
                            blurRadius: 3,
                            color: Colors.black,
                            offset: Offset(1, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          return const Text('No photo data.');
        },
      ),
    );
  }
}
