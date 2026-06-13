import 'package:flutter/material.dart';



class Freelancing extends StatelessWidget {
  const Freelancing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("INTRODUCTION FREELANCING")),
      body: Column(
        children: [
          Card(child: ListTile(title: Text("What is Freelancing?"))),
          Card(child: ListTile(title: Text("Freelancing is a form of self-employment where you offer specialized services to multiple clients on a contract or project basis, rather than committing to a single full-time employer"))),
         
        ],
      ),
    );
  }
}