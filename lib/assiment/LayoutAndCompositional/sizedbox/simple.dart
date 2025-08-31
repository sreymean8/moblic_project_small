import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    home: SimpleSizedBoxExample(),
  ));
}

class SimpleSizedBoxExample extends StatelessWidget {
  const SimpleSizedBoxExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple SizedBox Example')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const <Widget>[
            Text('Above SizedBox'),
            SizedBox(height: 20), // Adds vertical space
            Text('Below SizedBox'),
          ],
        ),
      ),
    );
  }
}
