import 'package:flutter/material.dart';

void main() {
  runApp(HelloFlutter());
}

class HelloFlutter extends StatelessWidget {
  const HelloFlutter({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Text(
            'Hello Flutter',
            style: TextStyle(fontSize: 20, color: Colors.blueAccent),
          ),
        ),
      ),
    );
  }
}
