import 'package:flutter/material.dart';

class MyBottomNavbar extends StatelessWidget {
  const MyBottomNavbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      selectedItemColor: Color(0xFF0F2027)
        ,
      backgroundColor: Colors.transparent,
        elevation: 0,
        items:[
      BottomNavigationBarItem(
      icon: Icon(Icons.home,
      ),
        label: 'Home'
    ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person),
        label: 'Profile'
      ),
    ]
    );
  }
}
