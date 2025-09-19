import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

void main() {
  runApp(FileApp());
}

class FileApp extends StatelessWidget {
  const FileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'File Demo', home: FileDemo());
  }
}

class FileDemo extends StatefulWidget {
  const FileDemo({super.key});

  @override
  State<FileDemo> createState() => _FileDemoState();
}

class _FileDemoState extends State<FileDemo> {
  TextEditingController addText = TextEditingController();
  List<String> textAsset = List.empty(growable: true);
  List<String> todoInternal = List.empty(growable: true);

  @override
  void initState() {
    super.initState();
    loadAsset();
  }

  Future<void> loadAsset() async {
    String fileText = await rootBundle.loadString('file/todo.txt');
    setState(() {
      textAsset.clear();
      textAsset = fileText.split('\n');
    });
  }

  Future<String> _getFilePath() async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<void> _writeToFile(List<String> content) async {
    final filePath = await _getFilePath();
    final file = File('$filePath/todoInternal.txt');
    if (!file.existsSync()) {
      file.create(recursive: true);
    }
    for (final str in content) {
      await file.writeAsString(str, mode: FileMode.append, flush: true);
    }
  }

  Future<void> _readFromFile() async {
    try {
      todoInternal.clear();
      final filePath = await _getFilePath();
      final file = File('$filePath/todoInternal.txt');
      if (!file.existsSync()) {
        file.create(recursive: true);
      }
      String content = await file.readAsString();
      setState(() {
        todoInternal = content.split('\n');
      });
    } catch (e) {
      setState(() {
        todoInternal.clear();
        todoInternal.add('Error Reading File: $e');
      });
    }
  }

  Future<void> _deleteFile() async {
    try {
      final filePath = await _getFilePath();
      final file = File('$filePath/todoInternal.txt');
      await file.delete();
      setState(() {
        todoInternal.clear();
      });
    } catch (e) {
      setState(() {
        todoInternal.clear();
        todoInternal.add('Error Delete File: $e');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('File Demo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                loadAsset();
              },
              child: Text('Read Asset File'),
            ),
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                padding: EdgeInsets.all(8),
                itemCount: textAsset.length,
                itemBuilder: (context, index) {
                  return ListTile(title: Text(textAsset[index]));
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                _deleteFile();
              },
              child: Text('Delete Internal File'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _readFromFile();
              },
              child: Text('Read Internal File'),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: addText,
                    decoration: InputDecoration(
                      labelText: 'write text to internal file',
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    todoInternal.add('${addText.text}\n');
                    _writeToFile(todoInternal);
                    addText.clear();
                  },
                  child: Text('Write to internal'),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                    children: todoInternal.map((e)=>Text(e)).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
