import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: SimpleAppBarExample(),
  ));
}

class SimpleAppBarExample extends StatelessWidget {
  const SimpleAppBarExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
      ),
      body: const Center(child: Text('Content goes here')),
    );
  }
}

