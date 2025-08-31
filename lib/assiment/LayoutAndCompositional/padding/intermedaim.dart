import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    home: IntermediatePaddingExample(),
  ));
}

class IntermediatePaddingExample extends StatelessWidget {
  const IntermediatePaddingExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Intermediate Padding Example')),
      body: Container(
        color: Colors.grey.shade300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.only(left: 16.0, top: 16.0),
              // padding:
              child: Text(
                'Left & Top Padding',
                style: TextStyle(fontSize: 18),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Button with Symmetric Padding'),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
              child: Text(
                'Padding with fromLTRB',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
