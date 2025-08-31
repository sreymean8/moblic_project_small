import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: IntermediateTextButtonExample(),
      ),
    ),
  );
}

class IntermediateTextButtonExample extends StatelessWidget {
  const IntermediateTextButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton.icon(
        icon: const Icon(Icons.info_outline),
        label: const Text('Details'),
        onPressed: () {},
        style: TextButton.styleFrom(
          foregroundColor: Colors.teal, // Text and icon color
          splashFactory: InkRipple.splashFactory,
        ),
      ),
    );
  }
}

