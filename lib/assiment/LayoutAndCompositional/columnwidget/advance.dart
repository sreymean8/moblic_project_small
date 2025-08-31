import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// User Model
class User {
  final String name;
  final String email;
  final String pictureUrl;

  User({required this.name, required this.email, required this.pictureUrl});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: '${json['name']['first']} ${json['name']['last']}',
      email: json['email'],
      pictureUrl: json['picture']['large'],
    );
  }
}

// Fetch user from API
Future<User> fetchUser() async {
  final response = await http.get(Uri.parse('https://randomuser.me/api/'));
  if (response.statusCode == 200) {
    return User.fromJson(json.decode(response.body)['results'][0]);
  } else {
    throw Exception('Failed to load user');
  }
}

void main() {
  runApp(const MyApp());
}

// App Root
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advanced Column Example',
      home: Scaffold(
        appBar: AppBar(title: const Text('Random User Profile')),
        body: const AdvancedColumnExample(),
      ),
    );
  }
}

// Main Column Widget
class AdvancedColumnExample extends StatefulWidget {
  const AdvancedColumnExample({super.key});

  @override
  State<AdvancedColumnExample> createState() => _AdvancedColumnExampleState();
}

class _AdvancedColumnExampleState extends State<AdvancedColumnExample> {
  late Future<User> futureUser;

  @override
  void initState() {
    super.initState();
    futureUser = fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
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
              crossAxisAlignment: CrossAxisAlignment.center,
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
                const SizedBox(height: 8),
                Text(
                  user.email,
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            );
          }
          return const Text('No user data.');
        },
      ),
    );
  }
}
