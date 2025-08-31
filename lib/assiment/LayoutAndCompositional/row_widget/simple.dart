import 'package:flutter/material.dart';
void main(List<String> args) {
  runApp(MaterialApp(
    home: SimpleRowExample(),
  ));
}
class SimpleRowExample extends StatelessWidget {
  const SimpleRowExample({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Icon(Icons.star, color: Colors.amber),
        SizedBox(width: 10),
        Text('Star Icon'),
      ],
    );
  }
}
