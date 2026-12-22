import 'package:flutter/material.dart';
import 'package:language/components/category.dart';
import 'package:language/screens/family_page.dart';
import 'package:language/screens/number_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey,
        appBar: AppBar(
          title: const Text(
            'language',
            style: TextStyle(fontSize: 30),
          ),
          backgroundColor: Colors.brown,
        ),
        body: Column(
          children: [
            Category(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return NumberPage();
                    },
                  ),
                );
              },
              text: 'number',
              color: Colors.yellow,
            ),
            Category(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return FamilyPge();
                    },
                  ),
                );
              },
              text: 'family member',
              color: Colors.green,
            ),
            Category(
              onTap: () {},
              text: 'colors',
              color: Colors.purple,
            ),
            Category(
              onTap: () {},
              text: 'Phases',
              color: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
