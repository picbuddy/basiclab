import 'package:flutter/material.dart';
import 'package:project1/authentication.dart';
import 'package:project1/authservice.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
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
        title: Text('email sign up'),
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
              obscureText: true,
              decoration: InputDecoration(hintText: 'password'),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: _signup, child: Text('email sign up'),)
          ],
        ),
      ),
    );
  }

  _signup() async {
    final user = await auth.createUserWithEmailAndPassword(email.text, password.text);
    if (user != null) {
      print('User created successfully');
      Navigator.push(context, MaterialPageRoute(builder: (context)=>MyLoginHome()),);
    }
  }
}
