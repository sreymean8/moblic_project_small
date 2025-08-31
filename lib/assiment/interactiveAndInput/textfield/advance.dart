import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

class Post {
  final String title;
  Post({required this.title});
  factory Post.fromJson(Map<String, dynamic> json) => Post(title: json['title']);
}

void main() {
  runApp(const MaterialApp(
    home: AdvancedTextFieldExample(),
  ));
}

class AdvancedTextFieldExample extends StatefulWidget {
  const AdvancedTextFieldExample({super.key});

  @override
  State<AdvancedTextFieldExample> createState() => _AdvancedTextFieldExampleState();
}

class _AdvancedTextFieldExampleState extends State<AdvancedTextFieldExample> {
  List<Post> _posts = [];
  List<Post> _filteredPosts = [];
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _fetchPosts();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _fetchPosts() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      setState(() {
        _posts = jsonResponse.map((post) => Post.fromJson(post)).toList();
        _filteredPosts = _posts;
      });
    } else {
      throw Exception('Failed to load posts');
    }
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      setState(() {
        _filteredPosts = _posts
            .where((post) => post.title.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Post Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                labelText: 'Search posts',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          Expanded(
            child: _filteredPosts.isEmpty
                ? const Center(child: Text('No posts found.'))
                : ListView.builder(
                    itemCount: _filteredPosts.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(_filteredPosts[index].title),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
