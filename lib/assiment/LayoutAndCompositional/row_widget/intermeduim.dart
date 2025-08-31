import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  home: Scaffold(
    body: IntermediateRowExample(),
  ),
));

class IntermediateRowExample extends StatelessWidget {
  const IntermediateRowExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100, // Constrain height to see cross-axis alignment clearly
      color: Colors.lightBlue.shade100,
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Icon(Icons.star, size: 50),
          Icon(Icons.star, size: 30),
          Icon(Icons.star, size: 50),
        ],
      ),
    );
  }
}

