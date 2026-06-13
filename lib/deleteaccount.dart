import 'package:flutter/material.dart';
import 'auth_services.dart';




class Deleteaccount extends StatelessWidget {
  const Deleteaccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Delete My Account")),
      body: Column(
        children: [
          Text("Verify With Password to continue"),
          SizedBox(height: 20),
        
          Text("Verify Password:"),
          TextFormField(),
         
          SizedBox(height: 20),
          Card(child: Text("Submit")),
   
        ],
      ),
    );
  }
}