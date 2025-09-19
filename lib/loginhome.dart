import 'package:flutter/material.dart';
import 'package:project1/authentication.dart';
import 'authservice.dart';

class LoginHome extends StatefulWidget {
  const LoginHome({super.key});

  @override
  State<LoginHome> createState() => _LoginHomeState();
}

class _LoginHomeState extends State<LoginHome> {
  final auth = AuthService();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login Success'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Login Success'),
            SizedBox(height: 50,),
            ElevatedButton(onPressed: () async {
              await auth.signOut();
              Navigator.push(context, MaterialPageRoute(builder: (context) => MyLoginHome()));
            }, child: Text('Sign Out'))
          ],
        ),

      ),
    );
  }
}
