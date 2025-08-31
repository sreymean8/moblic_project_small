import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('Intermediate Expanded Example')),
        body: IntermediateExpandedExample(),
      ),
    );
  }
}

class IntermediateExpandedExample extends StatelessWidget {
  const IntermediateExpandedExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          flex: 2,
          child: Container(height: 100, color: Colors.yellow),
        ),
        Expanded(
          flex: 1,
          child: Container(height: 100, color: Colors.orange),
        ),
      ],
    );
  }
}

