import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar:  AppBar(title: Text('Advanced ElevatedButton')),
        body: const AdvancedElevatedButtonExample(),
      ),
    ),
  );
}

class AdvancedElevatedButtonExample extends StatefulWidget {
  const AdvancedElevatedButtonExample({super.key});

  @override
  State<AdvancedElevatedButtonExample> createState() =>
      _AdvancedElevatedButtonExampleState();
}

class _AdvancedElevatedButtonExampleState
    extends State<AdvancedElevatedButtonExample> {
  bool _isLoading = false;
  String _statusMessage = 'Submit New Post';

  Future<void> _submitPost() async {
    setState(() {
      _isLoading = true;
      _statusMessage = 'Submitting...';
    });

    try {
      final response = await http.post(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(<String, String>{
          'title': 'Flutter POST Request',
          'body': 'This is a test post.',
          'userId': '1',
        }),
      );

      if (response.statusCode == 201) {
        setState(() {
          _statusMessage = 'Post Submitted Successfully!';
        });
      } else {
        setState(() {
          _statusMessage = 'Failed to submit post.';
        });
      }
    } catch (e) {
      setState(() {
        _statusMessage = 'Error: ${e.toString()}';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });

      // Reset status message after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _statusMessage = 'Submit New Post';
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            onPressed: _isLoading ? null : _submitPost,
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Submit Post'),
          ),
          const SizedBox(height: 16),
          Text(
            _statusMessage,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
