import 'package:flutter/material.dart';
import 'intro.dart';


class Introduction extends StatelessWidget {
  const Introduction({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("INTRODUCTION TO DIGITAL MARKETING")),
      body: Column(
        children: [
          Card(child: ListTile(title: Text("What is digital Marketing?"))),
          Card(child: ListTile(title: Text("Digital marketing the use of social media media channels to market products and services in order to reach consumers"))),
         
        ],
      ),
    );
  }
}