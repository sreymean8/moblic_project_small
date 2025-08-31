import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    home: SimplePaddingExample(),
  ));
}

class SimplePaddingExample extends StatelessWidget {
  const SimplePaddingExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Padding Example')),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'This text has padding around it.',
          style: TextStyle(
            fontSize: 18,
            backgroundColor: Colors.lightGreenAccent,
          ),
        ),
      ),
    );
  }
}
