import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('Intermediate Stack Example')),
      body: IntermediateStackExample(),
    ),
  ));
}

class IntermediateStackExample extends StatelessWidget {
  const IntermediateStackExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 300,
        color: Colors.grey,
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 10,
              top: 10,
              child: Container(width: 50, height: 50, color: Colors.red),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: Container(width: 50, height: 50, color: Colors.green),
            ),
            Positioned(
              left: 10,
              bottom: 10,
              child: Container(width: 50, height: 50, color: Colors.blue),
            ),
            Positioned(
              right: 10,
              bottom: 10,
              child: Container(width: 50, height: 50, color: Colors.yellow),
            ),
          ],
        ),
      ),
    );
  }
}
