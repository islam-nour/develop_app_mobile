import 'package:flutter/material.dart';
import 'package:journey_app/App_data.dart';

class Trip_details extends StatelessWidget {
  const Trip_details({
    super.key,
    required this.toggleFavorite,
    required this.isFavorite,
  });
  static const routeName = '/Trip_details';
  final Function toggleFavorite;
  final Function isFavorite;
  Widget buildInfo(String title, List<String> activities, int Index) {
    return Column(
      children: [
        const SizedBox(height: 13),
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 3),
        Container(
          height: Index == 0 ? 230 : 290,
          margin: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Color(0xFFE3F2FD),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: activities.length,
              itemBuilder: (ctx, index) => Card(
                elevation: 7,
                color: Color(0xFF64B5F6),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Row(
                    children: [
                      if (Index == 0)
                        const Icon(
                          Icons.check_circle,
                          size: 25,
                          color: Color.fromARGB(255, 255, 255, 255),
                        )
                      else if (Index == 1)
                        CircleAvatar(
                          radius: 23,
                          backgroundColor: Color.fromARGB(255, 8, 49, 198),
                          child: Text(
                            'Day${index + 1}',
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Text(
                            activities[index],
                            style: const TextStyle(
                              fontSize: 19,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget build(BuildContext context) {
    final id = ModalRoute.of(context)?.settings.arguments as String;
    final filterTrip = Trips_data.firstWhere((trip) => trip.id == id);
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
        automaticallyImplyLeading: false,
        title: Text(
          filterTrip.title,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 25,
                fontWeight: FontWeight.bold,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 6, left: 6, right: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(16)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 5,
                    offset: const Offset(1, 3),
                  ),
                ],
              ),
              height: 300,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(16)),
                child: Image.network(filterTrip.imageUrl, fit: BoxFit.cover),
              ),
            ),
            buildInfo('Activities', filterTrip.activities, 0),
            buildInfo('Program', filterTrip.program, 1),
            const SizedBox(height: 50),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(
          isFavorite(id)
              ? Icons.favorite_rounded
              : Icons.favorite_border_outlined,
          color: Colors.red,
          size: 33,
        ),
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),
        onPressed: () => toggleFavorite(id),
      ),
    );
  }
}
