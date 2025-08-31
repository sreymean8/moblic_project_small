import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp( MaterialApp(
    home: AdvancedTextButtonExample(),
  ));
}


// Models
class User {
  final int id;
  final String name;
  User({required this.id, required this.name});
}

class Post {
  final String title;
  final String body;
  Post({required this.title, required this.body});
  factory Post.fromJson(Map<String, dynamic> json) =>
      Post(title: json['title'], body: json['body']);
}

// Main screen with the TextButton
class AdvancedTextButtonExample extends StatelessWidget {
  final User user = User(id: 1, name: 'Leanne Graham'); // Mock user for example

  AdvancedTextButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('User: ${user.name}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            TextButton.icon(
              icon: const Icon(Icons.list),
              label: const Text('View Posts'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => UserPostsScreen(userId: user.id),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Screen to display user's posts
class UserPostsScreen extends StatefulWidget {
  final int userId;
  const UserPostsScreen({super.key, required this.userId});

  @override
  State<UserPostsScreen> createState() => _UserPostsScreenState();
}

class _UserPostsScreenState extends State<UserPostsScreen> {
  late Future<List<Post>> futurePosts;

  @override
  void initState() {
    super.initState();
    futurePosts = fetchUserPosts(widget.userId);
  }

  Future<List<Post>> fetchUserPosts(int userId) async {
    final response = await http
        .get(Uri.parse('https://jsonplaceholder.typicode.com/posts?userId=$userId'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((post) => Post.fromJson(post)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Posts')),
      body: FutureBuilder<List<Post>>(
        future: futurePosts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Post post = snapshot.data![index];
                return ListTile(
                  title: Text(post.title),
                  subtitle: Text(post.body),
                );
              },
            );
          }
          return const Center(child: Text('No posts found.'));
        },
      ),
    );
  }
}
