import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

class CurvedNavbarDemo extends StatefulWidget {
  const CurvedNavbarDemo({super.key});

  @override
  State<CurvedNavbarDemo> createState() => _CurvedNavbarDemoState();
}

class _CurvedNavbarDemoState extends State<CurvedNavbarDemo> {

  int currentIndex = 0;

  final screens = [
    Center(child: Text("Home",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Favorite",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Profile",style: TextStyle(fontSize: 24),),),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      backgroundColor: Colors.blue,
      bottomNavigationBar: CurvedNavigationBar(items: [
        Icon(Icons.home),
        Icon(Icons.favorite),
        Icon(Icons.person),
      ],
      backgroundColor: Colors.blue,
      buttonBackgroundColor: Colors.grey,
      color: Colors.green,
      index: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}
