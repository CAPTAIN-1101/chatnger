import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  @override
  State<Search> createState() => SearchState();
}

class SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Search")),
      body: Container(
        padding: EdgeInsets.all(20),
        child: TextField(
          decoration: InputDecoration(
            labelText: "Search with User Id",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
          ),
        ),
      ),
    );
  }
}
