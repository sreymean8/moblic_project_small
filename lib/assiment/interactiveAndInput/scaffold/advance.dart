import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MaterialApp(
    home: AdvancedScaffoldExample(),
  ));
}
// Model for user data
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

// API Service
Future<User> fetchUser() async {
  final response = await http.get(Uri.parse('https://randomuser.me/api/'));
  if (response.statusCode == 200) {
    return User.fromJson(json.decode(response.body)['results'][0]);
  } else {
    throw Exception('Failed to load user');
  }
}

class AdvancedScaffoldExample extends StatefulWidget {
  const AdvancedScaffoldExample({super.key});

  @override
  State<AdvancedScaffoldExample> createState() => _AdvancedScaffoldExampleState();
}

class _AdvancedScaffoldExampleState extends State<AdvancedScaffoldExample> {
  late Future<User> futureUser;

  @override
  void initState() {
    super.initState();
    futureUser = fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<User>(
      future: futureUser,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Error: ${snapshot.error}')),
          );
        } else if (snapshot.hasData) {
          final user = snapshot.data!;
          return Scaffold(
            appBar: AppBar(
              title: Text(user.name),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(user.pictureUrl),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user.email,
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                // Action to contact user
              },
              tooltip: 'Contact User',
              child: const Icon(Icons.email),
            ),
          );
        }
        return const Scaffold(body: Center(child: Text('No user data.')));
      },
    );
  }
}
