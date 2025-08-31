import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: Simpletextexample(),
    )
  );
}
class Simpletextexample extends StatelessWidget {
  const Simpletextexample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("Hello, Flutter!"),
    );
  }
}