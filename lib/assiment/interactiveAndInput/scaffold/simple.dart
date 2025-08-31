import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: SimpleScaffoldExample(),
    ),
  );
}
class SimpleScaffoldExample extends StatelessWidget {
  const SimpleScaffoldExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Scaffold'),
      ),
      body: const Center(
        child: Text('This is the body of the Scaffold.'),
      ),
    );
  }
}
