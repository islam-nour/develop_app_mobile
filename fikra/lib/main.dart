import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Marouf nour islam'),
          backgroundColor: Colors.blue[300],
        ),
        body: Center(child: Image(image: AssetImage('images/hunter.png'))),
      ),
    ),
  );
}
