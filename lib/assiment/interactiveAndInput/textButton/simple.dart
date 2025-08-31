import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Simple TextButton')),
        body: SimpleTextButtonExample(),
      ),
    ),
  );
}

class SimpleTextButtonExample extends StatelessWidget {
  const SimpleTextButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          debugPrint('TextButton Tapped');
        },
        child: const Text('Learn More'),
      ),
    );
  }
}
