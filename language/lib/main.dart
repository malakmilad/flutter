import 'package:flutter/material.dart';
import 'package:language/screens/home_page.dart';

void main() {
  runApp(const Language());
}

class Language extends StatelessWidget {
  const Language({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
