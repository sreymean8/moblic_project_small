import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Model for Todo data
class Todo {
  final String title;
  final bool completed;

  Todo({required this.title, required this.completed});

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      title: json['title'],
      completed: json['completed'],
    );
  }
}

// API Service
Future<Todo> fetchTodo() async {
  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos/1'));
  if (response.statusCode == 200) {
    return Todo.fromJson(json.decode(response.body));
  } else {
    throw Exception('Failed to load todo slowlyR');
  }
}

void main() {
  runApp(const MyApp());
}

// Root Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text('Todo Item')),
        body: const AdvancedIconExample(),
      ),
    );
  }
}

// Main Widget
class AdvancedIconExample extends StatefulWidget {
  const AdvancedIconExample({super.key});

  @override
  State<AdvancedIconExample> createState() => _AdvancedIconExampleState();
}

class _AdvancedIconExampleState extends State<AdvancedIconExample> {
  late Future<Todo> futureTodo;

  @override
  void initState() {
    super.initState();
    futureTodo = fetchTodo();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: FutureBuilder<Todo>(
          future: futureTodo,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              debugPrint('Error: ${snapshot.error}');
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Failed to load todo.',
                    style: TextStyle(fontSize: 16, color: Color(0xFFd93327)),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        futureTodo = fetchTodo(); // Retry
                      });
                    },
                    child: const Text('Retry'),
                  ),
                ],
              );
            } else if (snapshot.hasData) {
              final todo = snapshot.data!;
              return ListTile(
                leading: Icon(
                  todo.completed ? Icons.check_box : Icons.check_box_outline_blank,
                  color: todo.completed ? Colors.green : Colors.grey,
                  size: 32.0,
                ),
                title: Text(
                  todo.title,
                  style: TextStyle(
                    fontSize: 18,
                    decoration: todo.completed ? TextDecoration.lineThrough : TextDecoration.none,
                  ),
                ),
              );
            }
            return const Text('No data.');
          },
        ),
      ),
    );
  }
}
