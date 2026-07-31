import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.cyan[700],
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 70.0,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage('images/islem.jpg'),
              ),
              Text(
                "Marouf Islem",
                style: TextStyle(
                  fontFamily: 'Pacifico',
                  fontSize: 36.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "APP programmer",
                style: TextStyle(
                  fontFamily: 'SourceSansPro',
                  color: Colors.grey.shade200,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 20.0,
                width: 200.0,
                child: Divider(color: Colors.cyan.shade100),
              ),
              Card(
                margin: EdgeInsets.all(10),
                color: Colors.white,
                child: ListTile(
                  leading: Icon(
                    Icons.phone_sharp,
                    size: 40,
                    color: Colors.cyan[700],
                  ),
                  title: Text(
                    "+213 555 555 545",
                    style: TextStyle(
                      fontFamily: 'SourceSansPro',
                      color: Colors.black87,
                      fontSize: 21.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Card(
                margin: EdgeInsets.all(10),
                color: Colors.white,
                child: ListTile(
                  leading: Icon(
                    Icons.email_rounded,
                    size: 40,
                    color: Colors.cyan[700],
                  ),
                  title: Text(
                    "islem.marouf@gmail.com",
                    style: TextStyle(
                      fontFamily: 'SourceSansPro',
                      color: Colors.black87,
                      fontSize: 17.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
