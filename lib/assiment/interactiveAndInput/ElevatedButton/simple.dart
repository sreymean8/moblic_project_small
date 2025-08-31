import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: SimpleElevatedButtonExample(),
      ),
    ),
  );
}

class SimpleElevatedButtonExample extends StatelessWidget {
  const SimpleElevatedButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          debugPrint('ElevatedButton Tapped');
        },
        child: const Text('Tap Me'),
      ),
    );
  }
}
