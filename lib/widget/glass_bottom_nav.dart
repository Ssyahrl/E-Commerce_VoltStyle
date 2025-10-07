import 'dart:ui';
import 'package:flutter/material.dart';
import '../views/HomePage.dart';

class GlassBottomNav extends StatefulWidget {
  @override
  _GlassBottomNavState createState() => _GlassBottomNavState();
}

class _GlassBottomNavState extends State<GlassBottomNav> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    Center(child: Text("Cart Page")),
    Center(child: Text("Favorites Page")),
    Center(child: Text("Messages Page")),
    Center(child: Text("Profile Page")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30.0),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  navItem(Icons.home, 0),
                  navItem(Icons.shopping_bag_outlined, 1),
                  navItem(Icons.favorite_border, 2),
                  navItem(Icons.chat_bubble_outline, 3),
                  navItem(Icons.person_outline, 4),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget navItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(isSelected ? 8 : 0),
        decoration: isSelected
            ? BoxDecoration(color: Colors.white, shape: BoxShape.circle)
            : BoxDecoration(),
        child: Icon(
          icon,
          color: isSelected ? Colors.brown : Colors.white,
          size: 28,
        ),
      ),
    );
  }
}
