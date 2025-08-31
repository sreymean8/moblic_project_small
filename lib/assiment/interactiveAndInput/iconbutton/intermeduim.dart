import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Intermediate IconButton Example')),
        body: const IntermediateIconButtonExample(),
      ),
    ),
  );
}

class IntermediateIconButtonExample extends StatelessWidget {
  const IntermediateIconButtonExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        icon: const Icon(Icons.volume_up),
        iconSize: 48.0,
        color: Colors.blueAccent,
        splashRadius: 30.0,
        tooltip: 'Increase volume',
        onPressed: () {
          debugPrint('Volume Up Pressed');
        },
      ),
    );
  }
}

