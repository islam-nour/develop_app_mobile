import 'package:flutter/material.dart';
import 'package:journey_app/screen/Filtter_screen.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 80,
            width: double.infinity,
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            alignment: Alignment.bottomCenter,
            color: Colors.lightBlue,
            child: Text(
              'Main',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 34,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          buildList('Categories', Icons.card_travel, () {
            Navigator.of(context).pushReplacementNamed('/');
          }),
          buildList('Filters', Icons.filter_list, () {
            Navigator.of(context).pushReplacementNamed(FiltersScreen.routeName);
          }),
        ],
      ),
    );
  }

  ListTile buildList(String title, IconData icon, VoidCallback tapLink) {
    return ListTile(
      leading: Icon(icon),
      title: Text(
        title,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      onTap: tapLink,
    );
  }
}
