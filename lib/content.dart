import 'package:flutter/material.dart';



class Content extends StatelessWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("INTRODUCTION FREELANCING")),
      body: Column(
        children: [
          Card(child: ListTile(title: Text("What is Content Marketing?"))),
          Card(child: ListTile(title: Text("Content marketing is the strategic process of creating and distributing valuable, relevant, and consistent material—such as blogs, videos, and social media posts—to attract and retain a defined audience"))),
         
        ],
      ),
    );
  }
}