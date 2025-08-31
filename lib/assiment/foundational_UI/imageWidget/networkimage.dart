import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: ImageWidgetIntermeduim(),
  ));
}

class ImageWidgetIntermeduim extends StatelessWidget {
  const ImageWidgetIntermeduim({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image Widget Network'),
      ),
      body: Center(
        child: SizedBox(
          width: 300,
          height: 200,
          child: Image.network('https://cdn.pixabay.com/photo/2025/08/03/15/10/cat-9752539_1280.jpg'),
        ),
      ),
    );
  }
}