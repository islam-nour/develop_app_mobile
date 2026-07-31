import 'package:flutter/material.dart';
import 'package:journey_app/model/Tripclass.dart';
import 'package:journey_app/screen/Favorites_screen.dart';
import 'package:journey_app/screen/catigory.dart';
import 'package:journey_app/widjet/Drawer_item.dart';

class TabScreen extends StatefulWidget {
  TabScreen({super.key, required this.selectedFilters});
  final List<Trip> selectedFilters;

  @override
  State<TabScreen> createState() => _TabScreenState();
}

class _TabScreenState extends State<TabScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> _screens = [
      {'screen': CategoryScreen(), 'title': 'Categories'},
      {
        'screen': Favorites(selectedFilters: widget.selectedFilters),
        'title': 'Favorites',
      },
    ];
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white, size: 28),
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        title: Text(
          _screens[_selectedIndex]['title'] as String,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      drawer: DrawerItem(),
      body: _screens[_selectedIndex]['screen'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.lightBlue,
        selectedItemColor: const Color.fromARGB(255, 0, 0, 155),
        unselectedItemColor: const Color.fromARGB(255, 179, 209, 238),
        currentIndex: _selectedIndex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Categories'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
