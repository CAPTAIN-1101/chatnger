import 'package:chatnger/login/login.dart';
import 'package:chatnger/login/splashScreen/splashScreen.dart';
import 'package:chatnger/pages/home.dart';
import 'package:chatnger/pages/massage.dart';
import 'package:chatnger/pages/post.dart';
import 'package:chatnger/pages/profile.dart';
import 'package:chatnger/pages/search.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatnger',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 0, 1, 6),
        ),
      ),
      home: Splashscreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  int index = 0;

  final screen = [Home(), Search(), Massage(), Post(), Profile()];

  final items = <Widget>[
    Icon(Icons.home, size: 30),
    Icon(Icons.search, size: 30),
    Icon(Icons.chat, size: 30),
    Icon(Icons.add, size: 30),
    Icon(Icons.person_3, size: 30),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[index],
      bottomNavigationBar: CurvedNavigationBar(
        items: items,
        index: index,
        onTap: (newIndex) => setState(() => index = newIndex),
      ),
      drawer: Profile(),
    );
  }
}
