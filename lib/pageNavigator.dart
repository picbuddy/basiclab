import 'package:flutter/material.dart';
import 'PageNavigatorHome.dart';
import 'page1.dart';
import 'page2.dart';

void main() {
  runApp(PageNavigator());
}

class PageNavigator extends StatelessWidget {
  const PageNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Page Navigator',
      initialRoute: '/main',
      routes: {
        '/main': (context) => PageNavigatorHome(),
        '/page1': (context) => Page1(),
        '/page2': (context) => Page2(),
      },
    );
  }
}
