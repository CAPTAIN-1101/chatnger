import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: Container(
        color: Colors.black,
        child: Column(
          children: [
            Text("Welcome buddy, \nWhats Going On!"),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              margin: EdgeInsets.symmetric(horizontal: 100),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Type Here",
                  hintText: "Let's Talk",
                ),
              ),
            ),
            ElevatedButton(onPressed: () {}, child: Icon(Icons.send)),
          ],
        ),
      ),
    );
  }
}
