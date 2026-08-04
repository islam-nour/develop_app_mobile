import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:journey_app/model/Tripclass.dart';
import 'package:journey_app/screen/Chat_screen.dart';
import 'package:journey_app/screen/Favorites_screen.dart';
import 'package:journey_app/screen/Profile.dart';
import 'package:journey_app/screen/Reel.dart';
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
      {'screen': ChatScreen()},
      {'screen': ReelsScreen(), 'title': 'Reels'},
      {'screen': ProfilePage(), 'title': 'Profile'},
    ];
    return Scaffold(
      appBar: _selectedIndex == 2 || _selectedIndex == 3
          ? null
          : _selectedIndex == 1
          ? null
          : AppBar(
              iconTheme: const IconThemeData(color: Colors.white, size: 28),
              automaticallyImplyLeading: false,
              centerTitle: true,
              backgroundColor: _selectedIndex == 3
                  ? Colors.black
                  : Colors.lightBlue,
              title: Text(
                (_screens[_selectedIndex]['title'] ?? '') as String,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              actions: [
                if (_selectedIndex == 0)
                  IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                        '/favorites',
                        arguments: widget.selectedFilters,
                      );
                    },
                  ),
                IconButton(
                  icon: const Icon(Icons.exit_to_app, color: Colors.white),
                  onPressed: () async {
                    await FirebaseAuth.instance.signOut();

                    if (!mounted) return;

                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil('/login', (route) => false);
                  },
                ),
              ],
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
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: _selectedIndex == 2
              ? Colors.black
              : const Color.fromARGB(255, 231, 244, 250),
        ),
        child: BottomNavigationBar(
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          currentIndex: _selectedIndex,
          selectedItemColor: _selectedIndex == 2
              ? Colors.white
              : const Color.fromARGB(255, 0, 0, 155),
          unselectedItemColor: _selectedIndex == 2
              ? Colors.white70
              : const Color.fromARGB(255, 179, 209, 238),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Categories',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.airplanemode_on_sharp),
              label: 'Chat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.video_collection),
              label: 'Reels',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
