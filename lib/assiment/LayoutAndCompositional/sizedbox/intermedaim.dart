import 'package:flutter/material.dart';
void main() {
  runApp( MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('Intermediate SizedBox Example')),
      body: IntermediateSizedBoxExample(),
    ),
  ));
}

class IntermediateSizedBoxExample extends StatelessWidget {
  const IntermediateSizedBoxExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 200,
        height: 50,
        child: ElevatedButton(
          onPressed: () {},
          child: const Text('Constrained Button'),
        ),
      ),
    );
  }
}
