import 'package:flutter/material.dart';
import 'package:store_app/screen/home_screen.dart';
import 'package:store_app/constant.dart';

void main() {
  runApp(const Store());
}

class Store extends StatelessWidget {
  const Store({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Store App',
      theme: ThemeData(
        primaryColor: kPrimaryColor,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
      ),
      home: HomeScreen(),
    );
  }
}
