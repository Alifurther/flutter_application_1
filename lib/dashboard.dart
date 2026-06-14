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
                leading: Icon(Icons.ads_click),
                trailing: Icon(Icons.insights),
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
              child: ListTile(
                leading: Icon(Icons.share),
                title: Text("SOCIAL MEDIA MARKETING"), subtitle: Text("Channels of Social Media Marketing")),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Searchengine()),
               );
            },

            child: Card(
              child: ListTile(
                leading: Icon(Icons.manage_search),
                trailing: Icon(Icons.trending_up),
                title: Text("S E O"), subtitle: Text("Metrics of Social Media Marketing")),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
               MaterialPageRoute(builder: (context) => const Freelancing()),);
            } ,
            child: Card(
              child: ListTile(
                leading: Icon(Icons.laptop_mac),
                trailing: Icon(Icons.monetization_on),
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
              child: ListTile(
                leading: Icon(Icons.post_add),
                trailing: Icon(Icons.read_more),
                title: Text("CONTENT MARKETING"), subtitle: Text("Social Media Brand")),
            ),
          ),
        ],
      ),
    );
  }
}