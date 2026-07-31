import 'package:flutter/material.dart';
import 'package:store_app/constant.dart';
import 'package:store_app/widjet/home/home_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: homeBar(),
      body: HomeBody(),
    );
  }

  AppBar homeBar() {
    return AppBar(
      backgroundColor: kPrimaryColor,
      elevation: 0,
      title: const Text(
        'Store App Electronics',
        style: TextStyle(
          color: Colors.white,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.italic,
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.menu),
          color: Colors.white,
          onPressed: () {},
        ),
      ],
    );
  }
}
