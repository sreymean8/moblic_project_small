import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    home: SimpleCenterExample(),
  ));
}

class SimpleCenterExample extends StatelessWidget {
  const SimpleCenterExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Center Example')),
      body: const Center(
        child: Text('Centered Text'),
      ),
    );
  }
}
