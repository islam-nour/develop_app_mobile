import 'package:flutter/material.dart';
import 'package:journey_app/widjet/Drawer_item.dart';

class FiltersScreen extends StatefulWidget {
  static const routeName = '/filters';
  final Function _setFilters;
  final Map<String, bool> currentFilters;
  FiltersScreen(this.currentFilters, this._setFilters);
  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  late bool issummer = false;
  late bool iswinter = false;
  late bool isforfamilly = false;
  @override
  void initState() {
    super.initState();
    issummer = widget.currentFilters['summer'] ?? false;
    iswinter = widget.currentFilters['winter'] ?? false;
    isforfamilly = widget.currentFilters['forfamilly'] ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              final selectedFilters = {
                'summer': issummer,
                'winter': iswinter,
                'forfamilly': isforfamilly,
              };
              widget._setFilters(selectedFilters);
            },
            icon: const Icon(Icons.save),
          ),
        ],
        automaticallyImplyLeading: false,
        iconTheme: const IconThemeData(color: Colors.white, size: 28),
        backgroundColor: Colors.lightBlue,
        title: Text(
          'Your Filters',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu_rounded), // غير الشكل هنا
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      drawer: DrawerItem(),
      body: Column(
        children: [
          SizedBox(height: 40),
          Expanded(
            child: ListView(
              children: [
                Switch(
                  'The trip Summer',
                  'Only include summer trips',
                  issummer,
                  (value) {
                    setState(() {
                      issummer = value;
                    });
                  },
                ),
                Switch(
                  'The trip Winter',
                  'Only include winter trips',
                  iswinter,
                  (value) {
                    setState(() {
                      iswinter = value;
                    });
                  },
                ),
                Switch(
                  'The trip For Family',
                  'Only include family trips',
                  isforfamilly,
                  (value) {
                    setState(() {
                      isforfamilly = value;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget Switch(
    String title,
    String subtitle,
    bool currentvalue,
    Function(bool) updatevalue,
  ) {
    return SwitchListTile(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return const Color.fromARGB(255, 2, 84, 151);
        }
        return const Color.fromARGB(255, 10, 51, 233);
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return const Color.fromARGB(255, 25, 182, 255);
        }
        return Colors.grey.shade300;
      }),
      inactiveTrackColor: Colors.grey.shade300, // لون الخلفية عند الإيقاف
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(left: 13.0),
        child: Text(subtitle),
      ),
      value: currentvalue,
      onChanged: (value) {
        updatevalue(value);
      },
    );
  }
}
