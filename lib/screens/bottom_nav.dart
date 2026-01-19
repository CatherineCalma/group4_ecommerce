import 'package:flutter/material.dart';
import 'package:group4_ecommerce/screens/account.dart';
import 'package:group4_ecommerce/screens/cart.dart';
import 'package:group4_ecommerce/screens/category.dart';
import 'package:group4_ecommerce/screens/home_page.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;

  final List<Widget> _screens =[
    Group4(),
    Category(),
    Cart(),
    Account(),
  ];

  void _ontapitem(int index){
    setState(() {
      _selectedIndex = index;
    });
  }
  @override
  Widget build(BuildContext contex) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        selectedItemColor: const Color.fromARGB(255, 117, 196, 228),
        unselectedItemColor: const Color.fromARGB(255, 203, 113, 221),
        currentIndex: _selectedIndex,
        onTap: _ontapitem,
         items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Category'
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Cart'
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Account'
          ),

         ]
      )
    );
  }
}