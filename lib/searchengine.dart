import 'package:flutter/material.dart';



class Searchengine extends StatelessWidget {
  const Searchengine({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("INTRODUCTION FREELANCING")),
      body: Column(
        children: [
          Card(child: ListTile(title: Text("What is SEO?"))),
          Card(child: ListTile(title: Text("SEO (Search Engine Optimization) is the process of improving your website's structure, content, and authority so search engines like Google can easily crawl, index, and rank your pages"))),
         
        ],
      ),
    );
  }
}