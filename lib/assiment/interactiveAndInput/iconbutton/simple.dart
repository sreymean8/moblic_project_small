import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Simple IconButton Example')),
        body: const SimpleIconButtonExample(),
      ),
    ),
  );
}

class SimpleIconButtonExample extends StatelessWidget {
  const SimpleIconButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        icon: const Icon(Icons.favorite),
        onPressed: () {
          debugPrint('IconButton Tapped');
        },
      ),
    );
  }
}

