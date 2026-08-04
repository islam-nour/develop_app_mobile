import 'package:flutter/material.dart';
import '../screen/trip_screen.dart';

class Categoryitem extends StatelessWidget {
  const Categoryitem({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.id,
  });
  final String id;
  final String title;
  final String imageUrl;
  void Move(BuildContext context) {
    Navigator.of(context).pushNamed(
      TripScreen.routeName,
      arguments: {'id': id, 'title': title, 'imageUrl': imageUrl},
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Move(context);
      },
      splashColor: Colors.blueAccent,
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(imageUrl, height: 250, fit: BoxFit.cover),
          ),
          Container(
            padding: const EdgeInsets.all(6),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
