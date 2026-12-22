import 'package:flutter/material.dart';
import 'package:tinnes/models/tune_model.dart';
import 'package:tinnes/widgets/tune_item.dart';

class Home_Page extends StatelessWidget {
  const Home_Page({super.key});
  final List<tune_model> tunes = const [
    tune_model(color: Colors.red, sound: 'note1.wav'),
    tune_model(color: Colors.orange, sound: 'note2.wav'),
    tune_model(color: Colors.blue, sound: 'note3.wav'),
    tune_model(color: Colors.grey, sound: 'note4.wav'),
    tune_model(color: Colors.green, sound: 'note5.wav'),
    tune_model(color: Colors.yellow, sound: 'note6.wav'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Flutter Tune'),
        backgroundColor: Colors.black,
      ),
      body: Column(
        // children: getTuneItems(),
        children: tunes.map((e) => Tune_Item(tune: e)).toList(),
        //  [

        // Tune_Item(
        //   color: Colors.red,
        // ),
        // Tune_Item(
        //   color: Colors.orange,
        // ),
        // Tune_Item(
        //   color: Colors.blue,
        // ),
        // Tune_Item(
        //   color: Colors.grey,
        // ),
        // Tune_Item(
        //   color: Colors.green,
        // ),
        // Tune_Item(
        //   color: Colors.yellow,
        // ),
        // ],
      ),
    );
  }

  List<Tune_Item> getTuneItems() {
    List<Tune_Item> items = [];
    for (var color in tunes) {
      items.add(Tune_Item(tune: color));
    }
    return items;
  }
}
