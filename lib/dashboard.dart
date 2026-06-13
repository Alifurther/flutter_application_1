import 'package:flutter/material.dart';
import 'package:flutter_application_1/content.dart';
import 'package:flutter_application_1/freelancing.dart';
import 'package:flutter_application_1/intro.dart';
import 'package:flutter_application_1/searchengine.dart';
import 'package:flutter_application_1/socialmedia.dart';
import 'profile.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 5, 29, 95),
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Profile()),
              );
            },
            child: Icon(Icons.person),
          ),
        ],
      ),
      body: Column(
        children: [
          GestureDetector(
                onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Introduction()),
               );
            },

            child: Card(
              child: ListTile(
                title: Text("INTRODUCTION"),
                subtitle: Text("Basics of Digital Marketing"),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Socialmedia()),);
            } ,
            child: Card(
              child: ListTile(title: Text("SOCIAL MEDIA MARKETING"), subtitle: Text("Channels of Social Media Marketing")),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Searchengine()),
               );
            },

            child: Card(
              child: ListTile(title: Text("S E O"), subtitle: Text("Metrics of Social Media Marketing")),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Freelancing()),);
            } ,
            child: Card(
              child: ListTile(
                title: Text("FREELANCING"),
                subtitle: Text("Freelancing Platforms"),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Content()),);
            } ,
            child: Card(
              child: ListTile(title: Text("CONTENT MARKETING"), subtitle: Text("Social Media Brand")),
            ),
          ),
        ],
      ),
    );
  }
}