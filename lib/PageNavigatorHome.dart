import 'package:flutter/material.dart';

class PageNavigatorHome extends StatelessWidget {
  const PageNavigatorHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page Navigator'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('THIS IS MAIN PAGE', style: TextStyle(fontSize: 30, color: Colors.blueAccent),),
            SizedBox(height: 50,),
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
    );
  }
}
