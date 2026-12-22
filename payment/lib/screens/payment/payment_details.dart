import 'package:flutter/material.dart';
import 'package:payment/screens/payment/payment_details_body.dart';
import 'package:payment/widgets/navbar.dart';

class PaymentDetailsView extends StatelessWidget {
  const PaymentDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: navbar(title: 'Payment Details'),
      body: const PaymentDetailsBody(),
    );
  }
}
