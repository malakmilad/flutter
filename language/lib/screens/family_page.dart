import 'package:flutter/material.dart';
import 'package:language/components/item.dart';
import 'package:language/models/number.dart';

class FamilyPge extends StatelessWidget {
  const FamilyPge({Key? key}) : super(key: key);
  final List<Number> numbers = const [
    Number(
      image: 'assets/images/numbers/number_one.png',
      en: 'ichi',
      ch: 'one',
      sound: 'sounds/numbers/number_one_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_two.png',
      en: 'Ni',
      ch: 'one',
      sound: 'sounds/numbers/number_two_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_three.png',
      en: 'San',
      ch: 'one',
      sound: 'sounds/numbers/number_three_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_four.png',
      en: 'Shi',
      ch: 'one',
      sound: 'sounds/numbers/number_four_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_five.png',
      en: 'Go',
      ch: 'one',
      sound: 'sounds/numbers/number_five_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_six.png',
      en: 'Roku',
      ch: 'one',
      sound: 'sounds/numbers/number_six_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_seven.png',
      en: 'Sebun',
      ch: 'one',
      sound: 'sounds/numbers/number_seven_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_eight.png',
      en: 'Hachi',
      ch: 'one',
      sound: 'sounds/numbers/number_eight_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_nine.png',
      en: 'Kyu',
      ch: 'one',
      sound: 'sounds/numbers/number_nine_sound.mp3',
    ),
    Number(
      image: 'assets/images/numbers/number_ten.png',
      en: 'ju',
      ch: 'one',
      sound: 'sounds/numbers/number_ten_sound.mp3',
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('family'),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return Item(
            number: numbers[index],
            color: Colors.green,
          );
        },
        // children: [
        // Item(number: numbers[0]),
        // Item(number: numbers[1]),
        // Item(number: numbers[2]),
        // Item(number: numbers[3]),
        // Item(number: numbers[4]),
        // Item(number: numbers[5]),
        // Item(number: numbers[6]),
        // Item(number: numbers[7]),
        // Item(number: numbers[8]),
        // Item(number: numbers[9]),
        // ],
      ),
    );
  }
}
