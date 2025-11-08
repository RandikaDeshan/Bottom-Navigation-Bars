import 'package:flutter/material.dart';

class BottomNavbarDemo extends StatefulWidget {
  const BottomNavbarDemo({super.key});

  @override
  State<BottomNavbarDemo> createState() => _BottomNavbarDemoState();
}

class _BottomNavbarDemoState extends State<BottomNavbarDemo> {

  int currentIndex = 0;

  final screens = [
    Center(child: Text("Home",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Search",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Profile",style: TextStyle(fontSize: 24),),),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: NavigationBar(destinations: [
        NavigationDestination(icon: Icon(Icons.home), label: "Home"),
        NavigationDestination(icon: Icon(Icons.search), label: "Search"),
        NavigationDestination(icon: Icon(Icons.person), label: "Profile"),
      ],
      selectedIndex: currentIndex,
        backgroundColor: Colors.blue,
        onDestinationSelected: (value) {
          setState(() {
            currentIndex = value;
          });
        },
      ),
    );
  }
}
