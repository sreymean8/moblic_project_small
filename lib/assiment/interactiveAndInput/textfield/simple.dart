import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: SimpleTextFieldExample(),
  ));
}

class SimpleTextFieldExample extends StatefulWidget {
  const SimpleTextFieldExample({super.key});

  @override
  State<SimpleTextFieldExample> createState() => _SimpleTextFieldExampleState();
}

class _SimpleTextFieldExampleState extends State<SimpleTextFieldExample> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showInput() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Your Input'),
        content: Text(_controller.text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple TextField Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter something',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _showInput,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
