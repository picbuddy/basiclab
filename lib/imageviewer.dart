import 'package:flutter/material.dart';

void main() {
  runApp(ImageViewer());
}

class ImageViewer extends StatefulWidget {
  const ImageViewer({super.key});

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<ImageViewer> {
  double w = 300.0;
  double h = 400.0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Image Viewer',
      home: Scaffold(
        appBar: AppBar(
          title: Text('Image Viewer'),
        ),
        body: Center(
          child: Image.asset('images/ghibli.png', width: w, height: h,),
        ),
        floatingActionButton: FloatingActionButton(onPressed: () {
          w -= 10;
          h -= 10;
          setState(() {

          });
        }, child: Icon(Icons.remove),),
      ),
    );
  }
}
