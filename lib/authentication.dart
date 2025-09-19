import 'package:flutter/material.dart';
import 'package:project1/signup.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'authservice.dart';
import 'loginhome.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyLoginApp());
}

class MyLoginApp extends StatelessWidget {
  const MyLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Authentication',
      home: MyLoginHome(),
    );
  }
}

class MyLoginHome extends StatefulWidget {
  const MyLoginHome({super.key});

  @override
  State<MyLoginHome> createState() => _MyLoginHomeState();
}

class _MyLoginHomeState extends State<MyLoginHome> {
  final auth = AuthService();
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    email.dispose();
    password.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Authentication'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: email,
              decoration: InputDecoration(hintText: 'email'),
            ),
            TextField(
              controller: password,
              decoration: InputDecoration(hintText: 'password'),
            ),
            ElevatedButton(onPressed: () async {
              final loginUser = await auth.loginUserWithEmailAndPassword(email.text, password.text);
              if (loginUser != null) {
                Navigator.push(context, MaterialPageRoute(builder: (context) => LoginHome()),);
              }
            }, child: Text('email login')),
            ElevatedButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => SignUp()));
            }, child: Text('email sign up')),
            ElevatedButton(onPressed: () async {
              final loginUser = await auth.loginWithGoogle();
              if (loginUser != null) {
                Navigator.push(context, MaterialPageRoute(builder: (context) => LoginHome()),);
              }
            }, child: Text('Google login')),
          ],
        ),
      ),
    );
  }
}
