import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Intermediate Column Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text('Column Layout')),
        body: const Center(
          child: IntermediateColumnExample(),
        ),
      ),
    );
  }
}

class IntermediateColumnExample extends StatelessWidget {
  const IntermediateColumnExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300, // Constrain the height to demonstrate vertical spacing
      color: Colors.yellow.shade100,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'Top',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
          Text(
            'Middle',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
          Text(
            'Bottom',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}

