import 'package:flutter/material.dart';
import '../model/Tripclass.dart';

void _defaultRemoveItem(String id) {
  // Default implementation for removing an item
}

class TripItems extends StatelessWidget {
  const TripItems({
    super.key,
    this.id = '',
    this.title = '',
    this.imageurl = '',
    this.duration = 0,
    this.season = Season.Spring,
    this.tripType = TripType.Exploration,
    this.removeItem = _defaultRemoveItem,
  });
  final String id;
  final String title;
  final String imageurl;
  final int duration;
  final Season season;
  final TripType tripType;
  final Function removeItem;

  void Carditem(BuildContext context) {
    Navigator.of(context).pushNamed('/Trip_details', arguments: id).then((
      result,
    ) {
      if (result != null) {
        removeItem(result);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Carditem(context),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 7,
        margin: const EdgeInsets.all(10),
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15),
                  ),
                  child: Image.network(
                    imageurl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 250,
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0),
                        Colors.black.withOpacity(0.7),
                      ],
                      stops: const [0.6, 0.9],
                    ),
                  ),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 2,
                          color: Colors.black,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                    softWrap: true,
                    overflow: TextOverflow.fade,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.family_restroom,
                        color: Color.fromARGB(255, 235, 212, 9),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        tripType.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.wb_sunny_sharp, color: Colors.orange),
                      const SizedBox(width: 6),
                      Text(
                        season.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.today_rounded, color: Colors.blue),
                      const SizedBox(width: 6),
                      Text(
                        '$duration days',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
