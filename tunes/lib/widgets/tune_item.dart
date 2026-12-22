import 'package:flutter/material.dart';
import 'package:tinnes/models/tune_model.dart';

class Tune_Item extends StatelessWidget {
  const Tune_Item({super.key, required this.tune});
  final tune_model tune;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          tune.playsound();
        },
        child: Container(
          color: tune.color,
        ),
      ),
    );
  }
}
