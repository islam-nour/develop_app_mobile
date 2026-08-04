import 'package:flutter/material.dart';
import 'package:journey_app/model/Tripclass.dart';

class Favorites extends StatelessWidget {
  final List<Trip> selectedFilters;
  static const String routeName = '/favorites';
  const Favorites({super.key, required this.selectedFilters});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Favorites')),
      body: (selectedFilters.isNotEmpty)
          ? ListView.builder(
              itemCount: selectedFilters.length,
              itemBuilder: (ctx, index) {
                final trip = selectedFilters[index];
                return Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade50, Colors.white],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 8,
                        offset: const Offset(2, 4),
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        trip.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      trip.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blueAccent,
                      ),
                    ),
                    subtitle: Text(
                      '${trip.duration} days - ${trip.season.name} - ${trip.tripType.name}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.blueAccent,
                      size: 20,
                    ),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        '/Trip_details',
                        arguments: trip.id,
                      );
                    },
                  ),
                );
              },
            )
          : Center(
              child: Text(
                'No favorites yet - start adding some!',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
            ),
    );
  }
}
