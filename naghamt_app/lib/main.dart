import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MusicWidget());
}

class MusicWidget extends StatefulWidget {
  const MusicWidget({super.key});

  @override
  State<MusicWidget> createState() => _MusicWidgetState();
}

class _MusicWidgetState extends State<MusicWidget> {
  final AudioPlayer player = AudioPlayer();

  @override
  void dispose() {
    player.dispose(); // مهم جدًا
    super.dispose();
  }

  Future<void> playSound(String soundFileName) async {
    await player.stop(); // إيقاف الصوت السابق
    await player.setVolume(1.0); // صوت واضح
    await player.play(AssetSource(soundFileName));
  }

  Expanded button(String soundFileName, String buttonText, Color textColor) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(top: 5.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(2),
          ),
          child: InkWell(
            onTap: () => playSound(soundFileName),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(
                    Icons.music_note_rounded,
                    color: textColor,
                    size: 30,
                  ),
                ),

                Text(
                  buttonText,
                  style: TextStyle(color: textColor, fontSize: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.purple[300],
        appBar: AppBar(
          title: const Text(
            'Music Player',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.purple,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            button('music-1.mp3', 'Samsung Galaxy', Colors.red),
            button('Spacetoon.mp3', 'Hunter', Colors.green),
            button('music-2.mp3', 'Nokia', Colors.black),
            button('music-4.mp3', 'iPhone 11', Colors.orange),
            button('music-5.mp3', 'WhatsApp', Colors.blue),
            button('music-6.mp3', 'Samsung S7', Colors.pink),
            button('music-7.mp3', 'iPhone 6', Colors.yellow),
          ],
        ),
      ),
    );
  }
}
