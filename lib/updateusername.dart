import 'package:flutter/material.dart';
import 'auth_services.dart';
class ChangeUsername extends StatelessWidget {
  const ChangeUsername({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Username")),
      body: Column(
        children: [
          Text("proceed to change username"),
          SizedBox(height: 20),
         
          Text("Input Your Password:"),
          TextFormField(),
          Text("New Username:"),
          TextFormField(),
          
          SizedBox(height: 20),
          Card(child: Text("Submit")),
   
        ],
      ),
    );
  }
}