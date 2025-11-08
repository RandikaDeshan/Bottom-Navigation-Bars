import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class AnimatedNavbarDemo extends StatefulWidget {
  const AnimatedNavbarDemo({super.key});

  @override
  State<AnimatedNavbarDemo> createState() => _AnimatedNavbarDemoState();
}

class _AnimatedNavbarDemoState extends State<AnimatedNavbarDemo> {

  int currentIndex = 0;

  final iconList = [
    Icons.home,
    Icons.explore,
    Icons.favorite,
    Icons.person
  ];

  final screens = [
    Center(child: Text("Home",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Explore",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Favorite",style: TextStyle(fontSize: 24),),),
    Center(child: Text("Profile",style: TextStyle(fontSize: 24),),),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      floatingActionButton: FloatingActionButton(onPressed: () {},
      child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: AnimatedBottomNavigationBar(
          icons: iconList,
          activeIndex: currentIndex,
          gapLocation: GapLocation.center,
          backgroundColor: Colors.blue,
          activeColor: Colors.white,
          notchSmoothness: NotchSmoothness.softEdge,
          onTap:(index) {
            setState(() {
              currentIndex = index;
            });
          },),
    );
  }
}
