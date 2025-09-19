import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MydbApp());
}

class MydbApp extends StatelessWidget {
  const MydbApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Firebase DB Demo',
      home: MydbAppHome(),
    );
  }
}

class MydbAppHome extends StatefulWidget {
  const MydbAppHome({super.key});

  @override
  State<MydbAppHome> createState() => _MydbAppHomeState();
}

class _MydbAppHomeState extends State<MydbAppHome> {
  String dbKey = '';
  String dbValue = '';

  Future<void> createData() async {
    FirebaseDatabase _realtime = FirebaseDatabase.instance;
    await _realtime.ref().child("test").set({"testID":"123",});
  }

  Future<void> readData() async {
    FirebaseDatabase _realtime = FirebaseDatabase.instance;
    DataSnapshot _snapshot = await _realtime.ref().child("test").get();
    Map<dynamic, dynamic> _value = _snapshot.value as Map<dynamic, dynamic>;
    dbKey = _value.keys.toString();
    dbValue = _value.values.toString();
    setState(() {

    });
  }

  Future<void> updateData() async {
    FirebaseDatabase _realtime = FirebaseDatabase.instance;
    await _realtime.ref().child("test").set({"testID":"Hello~~~",});
  }

  Future<void> deleteData() async {
    FirebaseDatabase _realtime = FirebaseDatabase.instance;
    await _realtime.ref().child("test").remove();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Firebase DB Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(onPressed: createData, child: Text('Create Data'),),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: readData, child: Text('Read Data'),),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: updateData, child: Text('Update Data'),),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: deleteData, child: Text('Delete Data'),),
            SizedBox(height: 10,),
            Text('$dbKey : $dbValue', style: TextStyle(color: Colors.blueAccent),)
          ],
        ),
      ),
    );
  }
}

