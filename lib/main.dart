import 'package:flutter/material.dart';
import 'package:navbar_demo_app/animated_navbar_demo.dart';
import 'package:navbar_demo_app/bottom_navbar_demo.dart';
import 'package:navbar_demo_app/curved_navbar_demo.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: AnimatedNavbarDemo(),
    );
  }
}

