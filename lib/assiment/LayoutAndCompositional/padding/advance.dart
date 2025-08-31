import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    home: AdvancedPaddingExample(),
  ));
}

class AdvancedPaddingExample extends StatelessWidget {
  const AdvancedPaddingExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create New Post')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // overall screen padding
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Post Title',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter title here',
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Post Content',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: TextField(
                  maxLines: 6,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Enter content here',
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Submission logic here
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text('Submit Post'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
