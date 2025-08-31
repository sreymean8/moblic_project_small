import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Model for user data
class User {
  final String name;
  final String pictureUrl;

  User({required this.name, required this.pictureUrl});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: '${json['name']['first']} ${json['name']['last']}',
      pictureUrl: json['picture']['large'],
    );
  }
}

class AdvancedIconButtonExample extends StatefulWidget {
  const AdvancedIconButtonExample({super.key});

  @override
  State<AdvancedIconButtonExample> createState() => _AdvancedIconButtonExampleState();
}

class _AdvancedIconButtonExampleState extends State<AdvancedIconButtonExample> {
  Future<User>? futureUser;

  @override
  void initState() {
    super.initState();
    _fetchNewUser();
  }

  void _fetchNewUser() {
    setState(() {
      futureUser = _callApi();
    });
  }

  Future<User> _callApi() async {
    final response = await http.get(Uri.parse('https://randomuser.me/api/?inc=name,picture'));
    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final userJson = jsonData['results'][0];
      return User.fromJson(userJson);
    } else {
      throw Exception('Failed to load user');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random User'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh User',
            onPressed: _fetchNewUser,
          ),
        ],
      ),
      body: Center(
        child: FutureBuilder<User>(
          future: futureUser,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (snapshot.hasData) {
              final user = snapshot.data!;
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(user.pictureUrl),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user.name,
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              );
            }
            return const Text('Press refresh to get a user.');
          },
        ),
      ),
    );
  }
}

void main() {
  runApp(
    const MaterialApp(
      home: AdvancedIconButtonExample(),
    ),
  );
}
