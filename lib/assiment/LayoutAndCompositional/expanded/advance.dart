import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AdvancedExpandedExample(),
    );
  }
}

// Your existing AdvancedExpandedExample code goes here...
class Message {
  final String text;
  final bool isSentByMe;

  Message({required this.text, required this.isSentByMe});
}

class AdvancedExpandedExample extends StatelessWidget {
  final List<Message> messages = [
    Message(text: "Hi there!", isSentByMe: false),
    Message(text: "Hello!", isSentByMe: true),
    Message(text: "How are you?", isSentByMe: false),
    Message(text: "I'm good, thanks! And you?", isSentByMe: true),
    Message(text: "Doing well!", isSentByMe: false),
  ];

  AdvancedExpandedExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat UI')),
      body: ListView.builder(
        itemCount: messages.length,
        itemBuilder: (context, index) {
          return _buildMessageRow(messages[index]);
        },
      ),
    );
  }

  Widget _buildMessageRow(Message message) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment:
            message.isSentByMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!message.isSentByMe) const CircleAvatar(child: Text('You')),
          if (!message.isSentByMe) const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: message.isSentByMe ? Colors.blue : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: message.isSentByMe ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
          if (message.isSentByMe) const SizedBox(width: 8),
          if (message.isSentByMe) const CircleAvatar(child: Text('Me')),
        ],
      ),
    );
  }
}
