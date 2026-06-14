import 'package:flutter/material.dart';
import 'auth_services.dart';
class ChangePassWord extends StatelessWidget {
  const ChangePassWord({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Password")),
      body: Column(
        children: [
          Text("proceed to change new password"),
          SizedBox(height: 20),
          Text("Input Email:"),
          TextFormField(),
          Text("Current Password:"),
          TextFormField(),
          Text("New Password:"),
          TextFormField(),
          Text("New Password:"),
          TextFormField(),
          SizedBox(height: 20),
          Card(child: Text("Submit")),
   
        ],
      ),
    );
  }
}