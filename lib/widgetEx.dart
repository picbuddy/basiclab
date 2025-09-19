import 'package:flutter/material.dart';

void main() {
  runApp(Hello());
}

class Hello extends StatefulWidget {
  const Hello({super.key});

  @override
  State<Hello> createState() => _HelloState();
}

class _HelloState extends State<Hello> {
  String strGreeting = '';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hello',
      home: Scaffold(
        appBar: AppBar(title: Text('Stateful Widget Example'),),
        body: Center(
          child: Column(
            children: <Widget>[
              ElevatedButton(onPressed: () {
                setState(() {
                  strGreeting = 'Hello Flutter';
                });
              }, child: Text('Press the button for greeting')),
              SizedBox(height: 50,),
              Text(strGreeting),
              SizedBox(height: 50,),
              ElevatedButton(onPressed: (){
                setState(() {
                  strGreeting = '';
                });
              }, child: Text('Clear')),
            ],
          ),
        ),
      ),
    );
  }
}
