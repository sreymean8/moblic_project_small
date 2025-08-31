import 'package:flutter/material.dart';


void main() {
  runApp(const MaterialApp(
    home: SimpleFabExample(),
  ));
}
class SimpleFabExample extends StatelessWidget {
  const SimpleFabExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple FAB')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action for FAB
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
