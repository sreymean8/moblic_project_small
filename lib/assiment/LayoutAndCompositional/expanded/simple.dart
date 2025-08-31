import 'package:flutter/material.dart';
void main(List<String> args) {
  runApp(MaterialApp(
    home: SimpleExpandedExample(),
  ));
}
class SimpleExpandedExample extends StatelessWidget {
  const SimpleExpandedExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(width: 100, height: 100, color: Colors.red),
        Expanded(
          child: Container(height: 100, color: Colors.green),
        ),
        Container(width: 100, height: 100, color: Colors.blue),
      ],
    );
  }
}
