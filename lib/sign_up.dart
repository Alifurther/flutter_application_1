import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'auth_services.dart';
import 'login.dart';
import 'dashboard.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});

  String email = "";
  String password = "";

  void register(BuildContext context) async {
    try {
      print(email);
      print(password);
      await authServices.value.register(
        emailAddress: email,
        userpassword: password,
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Dashboard()),
        (route) => false,
      );
    } on FirebaseAuthException catch (error) {
      print(error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color.fromARGB(255, 4, 22, 58),
      appBar: AppBar(title: Text("Sign up")),
      body: Column(
        children: [
          Text("WELCOME TO DIGITAL MARKETING 9ja", style: TextStyle(color: Colors.white)),
          Text("Create an Account to Start", style: TextStyle(color: Colors.white)),
          SizedBox(height: 20),
          Text("Full Name:", style: TextStyle(color: Colors.white)),
          TextFormField(),
          SizedBox(height: 10),
          Text("Email Address:", style: TextStyle(color: Colors.white)),
          TextFormField(
            onChanged: (value) {
              email = value;
            },
          ),
          SizedBox(height: 10),
          Text("Phone Number:", style: TextStyle(color: Colors.white)),
          TextFormField(),
          SizedBox(height: 10),
          Text("Password:", style: TextStyle(color: Colors.white)),
          TextFormField(
            obscureText: true,
            onChanged: (value) {
              password = value;
            },
          ),
          SizedBox(height: 10),
          Text("Confirm Password", style: TextStyle(color: Colors.white)),
          TextFormField(obscureText: true),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              register(context);
            },
            child: Text("Create Account"),
          ),
          SizedBox(height: 20),
          Text("Already have an account?", style: TextStyle(color: Colors.white)),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Login()),
              );
            },
            child: Text("Back to Login"),
          ),
        ],
      ),
    );
  }
}