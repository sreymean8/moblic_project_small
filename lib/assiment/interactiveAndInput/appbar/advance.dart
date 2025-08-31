import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Post {
  final String title;
  Post({required this.title});
  factory Post.fromJson(Map<String, dynamic> json) => Post(title: json['title']);
}

Future<List<Post>> fetchPosts() async {
  final response =
      await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
  if (response.statusCode == 200) {
    List jsonResponse = json.decode(response.body);
    return jsonResponse.map((post) => Post.fromJson(post)).toList();
  } else {
    throw Exception('Failed to load posts');
  }
}

class AdvancedAppBarExample extends StatefulWidget {
  const AdvancedAppBarExample({super.key});

  @override
  State<AdvancedAppBarExample> createState() => _AdvancedAppBarExampleState();
}

class _AdvancedAppBarExampleState extends State<AdvancedAppBarExample> {
  late Future<List<Post>> futurePosts;

  @override
  void initState() {
    super.initState();
    futurePosts = fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Post>>(
        future: futurePosts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final posts = snapshot.data!;
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 150.0,
                  flexibleSpace: const FlexibleSpaceBar(
                    title: Text('Posts'),
                    background: FlutterLogo(),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final post = posts[index];
                      return ListTile(
                        title: Text(post.title),
                      );
                    },
                    childCount: posts.length,
                  ),
                ),
              ],
            );
          } else {
            return const Center(child: Text('No posts found.'));
          }
        },
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: AdvancedAppBarExample(),
  ));
}
