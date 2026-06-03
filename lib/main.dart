import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MusicWidget());
}

class MusicWidget extends StatelessWidget {
  const MusicWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.lightBlueAccent,
          title: Text(
            'موسيقى..',
            style: TextStyle(fontSize: 20, color: Colors.black),
          ),
        ),
        body: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                final AudioPlayer player = AudioPlayer();
                player.play('منى علي.mp3' as Source);
              },
              child: Text('My music'),
            ),
          ],
        ),
      ),
    );
  }
}
