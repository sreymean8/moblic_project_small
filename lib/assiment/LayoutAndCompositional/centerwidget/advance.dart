import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
void main() {
  runApp(const MaterialApp(
    home: AdvancedCenterExample(),
  ));
}

// Simulate fetching data from an API
Future<String> fetchData() async {
  await Future.delayed(const Duration(seconds: 3));
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/1'));
  if (response.statusCode == 200) {
    return json.decode(response.body)['title'];
  } else {
    throw Exception('Failed to load data');
  }
}

class AdvancedCenterExample extends StatefulWidget {
  const AdvancedCenterExample({super.key});

  @override
  State<AdvancedCenterExample> createState() => _AdvancedCenterExampleState();
}

class _AdvancedCenterExampleState extends State<AdvancedCenterExample> {
  late Future<String> futureData;

  @override
  void initState() {
    super.initState();
    futureData = fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Advanced Center Example')),
      body: FutureBuilder<String>(
        future: futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else if (snapshot.hasData) {
            return Center(
              child: Text(
                'Data Loaded: ${snapshot.data}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24),
              ),
            );
          }
          return const Center(child: Text('No data.'));
        },
      ),
    );
  }
}
