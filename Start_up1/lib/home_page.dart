import 'package:flutter/material.dart';
import 'package:journey_app/App_data.dart';
import 'package:journey_app/screen/Favorites_screen.dart';
import 'package:journey_app/screen/Filtter_screen.dart';
import 'package:journey_app/screen/Profile.dart';
import 'package:journey_app/screen/Reel.dart';
import './screen/Trip_details.dart';
import '../screen/trip_screen.dart';
import '../screen/Tab_screen.dart';
import 'package:journey_app/model/Tripclass.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Trip> trips = Trips_data;
  List<Trip> selectedFilters = [];
  Map<String, bool> filters = {
    'summer': false,
    'winter': false,
    'forfamilly': false,
  };
  void _setFilters(Map<String, bool> filterData) {
    setState(() {
      filters = filterData;
      trips = Trips_data.where((trip) {
        if (filters['summer'] == true && trip.isInSummer != true) {
          return false;
        }
        if (filters['winter'] == true && trip.isInWinter != true) {
          return false;
        }
        if (filters['forfamilly'] == true && trip.isForFamilies != true) {
          return false;
        }
        return true;
      }).toList();
    });
  }

  void _toggleFavorite(String tripId) {
    final existingIndex = selectedFilters.indexWhere(
      (trip) => trip.id == tripId,
    );
    if (existingIndex >= 0) {
      setState(() {
        selectedFilters.removeAt(existingIndex);
      });
    } else {
      setState(() {
        selectedFilters.add(Trips_data.firstWhere((trip) => trip.id == tripId));
      });
    }
  }

  bool _isFavorite(String id) {
    return selectedFilters.any((trip) => trip.id == id);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Borel',
        textTheme: ThemeData.light().textTheme.copyWith(
          headlineSmall: TextStyle(
            color: Colors.blue,
            fontFamily: 'Borel',
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: TextStyle(
            color: Colors.white,
            fontFamily: 'Borel',
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) => TabScreen(selectedFilters: selectedFilters),
        TripScreen.routeName: (ctx) => TripScreen(trips),
        Trip_details.routeName: (ctx) => Trip_details(
          toggleFavorite: _toggleFavorite,
          isFavorite: _isFavorite,
        ),
        FiltersScreen.routeName: (ctx) => FiltersScreen(filters, _setFilters),
        ReelsScreen.routeName: (ctx) => const ReelsScreen(),
        ProfilePage.routeName: (ctx) => const ProfilePage(),
        Favorites.routeName: (ctx) =>
            Favorites(selectedFilters: selectedFilters),
      },
    );
  }
}
