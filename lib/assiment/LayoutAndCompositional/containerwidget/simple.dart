import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('Simple Container Example')),
      body: SimpleContainerExample(),
    ),
    debugShowCheckedModeBanner: false,
  ));
}

class SimpleContainerExample extends StatelessWidget {
  const SimpleContainerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 150.0,
        height: 150.0,
        color: Colors.red,
      ),
    );
  }
}
