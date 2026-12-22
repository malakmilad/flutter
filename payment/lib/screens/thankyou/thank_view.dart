import 'package:flutter/material.dart';
import 'package:payment/screens/thankyou/thank_you_body.dart';
import 'package:payment/widgets/navbar.dart';

class ThankYouScreen extends StatelessWidget {
  const ThankYouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navbar(title: ''),
      body: const ThankYouBody(),
    );
  }
}
