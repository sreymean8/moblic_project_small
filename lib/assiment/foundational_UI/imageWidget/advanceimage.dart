import 'package:flutter/material.dart';
// import 'package:training/assiment/simple_example/advance.dart';

void main(List<String> args) {
  runApp(
    const MaterialApp(
      home: AdvancedImageExample(),
    ),
  );
}

class AdvancedImageExample extends StatelessWidget {
  const AdvancedImageExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Loading Progress'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Image.network(
          // Request a random 400x300 image, grayscale and blurred
          'https://media.istockphoto.com/id/2169549413/photo/puppy-and-kitten-cuddling.jpg?s=2048x2048&w=is&k=20&c=xnwxF5zDWREE3OhnPrUv836p1NVEYA4l7Itwxs8OTL0=',
          loadingBuilder: (
            BuildContext context,
            Widget child,
            ImageChunkEvent? loadingProgress,
          ) {
            if (loadingProgress == null) {
              return child;
            }

            double? progress;
            String progressText = "Loading...";

            if (loadingProgress.expectedTotalBytes != null) {
              progress = loadingProgress.cumulativeBytesLoaded /
                  loadingProgress.expectedTotalBytes!;
              progressText = "${(progress * 100).round()}%";
            }

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    value: progress,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    progressText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
          errorBuilder: (
            BuildContext context,
            Object exception,
            StackTrace? stackTrace,
          ) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    color: Colors.red,
                    size: 48.0,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Failed to load image',
                    style: TextStyle(color: Colors.red),
                  ),
                ],
              ),
            );
          },
          fit: BoxFit.fitHeight,
        ),
      ),
    );
  }
}
