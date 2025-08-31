import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Simple Icon Widget")),
        body: const SimpleIconWidget(),
      ),
    ),
  );
}

class SimpleIconWidget extends StatelessWidget {
  const SimpleIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(
        Icons.grade,
        size: 100,
        color: Colors.amber,
        
      ),
    );
  }
}
