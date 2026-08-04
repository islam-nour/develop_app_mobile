import 'package:flutter/material.dart';
import '../widjet/reel_item.dart';
import 'package:journey_app/Reels_data.dart';

class ReelsScreen extends StatefulWidget {
  const ReelsScreen({super.key});
  static const routeName = '/reels';

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late PageController _pageController;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Make entire background black
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Full-screen vertical PageView
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: reels.length,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return ReelItem(
                reel: reels[index],
                isActive: index == currentIndex,
              );
            },
          ),

          // Top black bar (status bar safe area)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).padding.top,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
          ),
        ],
      ),
    );
  }
}
