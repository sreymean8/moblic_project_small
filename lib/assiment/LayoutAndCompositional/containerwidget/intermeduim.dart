import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('Intermediate Container Example')),
      body: IntermediateContainerExample(),
    ),
    debugShowCheckedModeBanner: false,
  ));
}
class IntermediateContainerExample extends StatelessWidget {
  const IntermediateContainerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16.0),
        margin: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: Colors.blueGrey,
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: const Text(
          'Decorated Container',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
