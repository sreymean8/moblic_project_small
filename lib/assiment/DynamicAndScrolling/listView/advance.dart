import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
void main() {
  runApp(const MaterialApp(
    home: AdvancedListViewExample(),
  ));
}

class Photo {
  final String id;
  final String author;
  final String downloadUrl;

  Photo({required this.id, required this.author, required this.downloadUrl});

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      author: json['author'],
      downloadUrl: json['download_url'],
    );
  }
}

class AdvancedListViewExample extends StatefulWidget {
  const AdvancedListViewExample({super.key});

  @override
  State<AdvancedListViewExample> createState() => _AdvancedListViewExampleState();
}

class _AdvancedListViewExampleState extends State<AdvancedListViewExample> {
  final _scrollController = ScrollController();
  final List<Photo> _photos = [];
  int _page = 1;
  bool _isLoading = false;
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    _fetchPhotos();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoading) {
      _fetchPhotos();
    }
  }

  Future<void> _fetchPhotos() async {
    if (_isLoading || !_hasMore) return;
    setState(() {
      _isLoading = true;
    });

    final response =
        await http.get(Uri.parse('https://picsum.photos/v2/list?page=$_page&limit=10'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      if (jsonResponse.isEmpty) {
        setState(() {
          _hasMore = false;
        });
      } else {
        setState(() {
          _page++;
          _photos.addAll(jsonResponse.map((photo) => Photo.fromJson(photo)).toList());
        });
      }
    } else {
      // Handle error accordingly, e.g., show a snackbar or log
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Infinite Photo Scroll')),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: _photos.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _photos.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final photo = _photos[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.network(
                  photo.downloadUrl,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Photo by ${photo.author}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
