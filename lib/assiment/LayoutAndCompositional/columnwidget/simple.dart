import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Column Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text('Column Example')),
        body: const Center(
          child: SimpleColumnExample(),
        ),
      ),
    );
  }
}

class SimpleColumnExample extends StatelessWidget {
  const SimpleColumnExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text('First Item', style: TextStyle(fontSize: 20)),
        SizedBox(height: 10),
        Text('Second Item', style: TextStyle(fontSize: 20)),
        SizedBox(height: 10),
        Icon(Icons.star, size: 40, color: Colors.amber),
      ],
    );
  }
}
