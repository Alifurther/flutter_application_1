import 'package:flutter/material.dart';

class Socialmedia extends StatelessWidget {
  const Socialmedia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SOCIAL MEDIA MARKETING")),
      body: Column(
        children: [
          Card(child: ListTile(title: Text("What is Social Media Marketing?"))),
          Card(child: ListTile(title: Text("Social media marketing (SMM) is the use of social media platforms to interact with customers to build brands, increase sales, and drive website traffic. "))),
          
        ],
      ),
    );
  }
}