import 'package:flutter/material.dart';

class WeatherBody extends StatelessWidget {
  const WeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'there is no weather start',
              style: TextStyle(fontSize: 30),
            ),
            Text(
              'searching now',
              style: TextStyle(fontSize: 30),
            ),
          ],
        ),
      ),
    );
  }
}
