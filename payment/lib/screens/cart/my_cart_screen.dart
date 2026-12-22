import 'package:flutter/material.dart';
import 'package:payment/screens/cart/my_cart_body.dart';
import 'package:payment/widgets/navbar.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navbar(
        title: 'My Cart',
      ),
      body: const MyCartBody(),
    );
  }
}
