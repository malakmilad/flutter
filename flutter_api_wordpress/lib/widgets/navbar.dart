import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.white,
      title: const Text(
        'Ecommerce',
        style: TextStyle(
          color: Colors.black,
        ),
      ),
      actions: const [
        Icon(
          Icons.notifications_none,
          color: Colors.black,
        ),
        SizedBox(
          width: 10,
        ),
        Icon(
          Icons.shopping_cart,
          color: Colors.black,
        ),
        SizedBox(
          width: 10,
        ),
      ],
    );
  }
}
