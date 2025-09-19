import 'package:flutter/material.dart';
import 'calc.dart';
import 'imageviewer.dart';
import 'widgetEx.dart';

void main() {
  runApp(TabBarView());
}

class TabBarView extends StatelessWidget {
  const TabBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tabbar View Example',
      home: TabBarViewHome(),
    );
  }
}

class TabBarViewHome extends StatefulWidget {
  const TabBarViewHome({super.key});

  @override
  State<TabBarViewHome> createState() => _TabBarViewHomeState();
}

class _TabBarViewHomeState extends State<TabBarViewHome> {
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[CalcHome(), ImageViewer(), Hello()];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tabbar View Example'),
      ),
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_filled),
              label: 'Calc',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.photo_camera),
              label: 'Image',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.podcasts),
              label: 'Hello',
            ),
      ],
      currentIndex: _selectedIndex,
      selectedItemColor: Colors.blueAccent,
      onTap: _onItemTapped,
      ),
    );
  }
}
