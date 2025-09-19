import 'package:flutter/material.dart';

/*
void main() {
  runApp(const MaterialApp(home: Text('Hello World'),));
}
*/

/*
void main() {
  runApp(const MaterialApp(home: Center(child: Text('Hello World'))));
}
*/

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: Colors.blueAccent,
      body: Center(
        child: Text(
          'Hello World',
          style: TextStyle(fontSize: 40, color: Colors.white),
        ),
      ),
    ),
  ));
}