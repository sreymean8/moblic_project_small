import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    home: IntermediateCenterExample(),
  ));
}

class IntermediateCenterExample extends StatelessWidget {
  const IntermediateCenterExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Intermediate Center Example')),
      body: Container(
        color: Colors.amber.shade100,
        child: const Center(
          widthFactor: 2.0,
          heightFactor: 2.0,
          child: Text('Child'),
        ),
      ),
    );
  }
}
