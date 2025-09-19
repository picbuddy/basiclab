import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page Navigator',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Page Navigator'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text('THIS IS PAGE 1', style: TextStyle(fontSize: 30, color: Colors.blueAccent),),
              SizedBox(height: 100,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  ElevatedButton(onPressed: () {
                    Navigator.pushReplacementNamed(context, '/main');
                  }, child: Text('main'),),
                  ElevatedButton(onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/page1');
                  }, child: Text('page1'),),
                  ElevatedButton(onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/page2');
                  }, child: Text('page2'))
                ],)
            ],
          ),
        ),
      ),
    );
  }
}
