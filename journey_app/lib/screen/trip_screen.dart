import 'package:flutter/material.dart';
import 'package:journey_app/model/Tripclass.dart';
import '../widjet/Trip_items.dart';

class TripScreen extends StatefulWidget {
  static const routeName = '/Trip';
  final List<Trip> trips;
  TripScreen(this.trips, {super.key});
  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> {
  late String titl = '';
  late List<Trip> filtertrips = [];
  bool _loadedInitData = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (!_loadedInitData) {
      final route =
          ModalRoute.of(context)?.settings.arguments as Map<String, String>?;

      titl = route?['title'] ?? 'Trip';
      final id = route?['id'];

      filtertrips = widget.trips.where((trip) {
        return trip.categories.contains(id);
      }).toList();

      _loadedInitData = true;
    }

    super.didChangeDependencies();
  }

  void _removeItem(String id) {
    setState(() {
      filtertrips.removeWhere((trip) => trip.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          titl,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.lightBlue,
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
      body: ListView.builder(
        itemBuilder: (context, index) {
          return TripItems(
            id: filtertrips[index].id,
            title: filtertrips[index].title,
            imageurl: filtertrips[index].imageUrl,
            duration: filtertrips[index].duration,
            season: filtertrips[index].season,
            tripType: filtertrips[index].tripType,
            removeItem: _removeItem,
          );
        },
        itemCount: filtertrips.length,
      ),
    );
  }
}
