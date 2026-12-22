import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class tune_model {
  final Color color;
  final String sound;
  const tune_model({required this.color, required this.sound});
  void playsound() {
    final player = AudioPlayer();
    player.play(AssetSource(sound));
  }
}
