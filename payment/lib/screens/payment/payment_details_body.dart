import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:payment/screens/payment/payment_list_view.dart';
import 'package:payment/screens/thankyou/thank_view.dart';
import 'package:payment/widgets/custom_button.dart';
import 'package:payment/widgets/custom_credit_cart.dart';

class PaymentDetailsBody extends StatefulWidget {
  const PaymentDetailsBody({super.key});

  @override
  State<PaymentDetailsBody> createState() => _PaymentDetailsBodyState();
}

class _PaymentDetailsBodyState extends State<PaymentDetailsBody> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: PaymentMethodList()),
        SliverToBoxAdapter(
          child: CustomCreditCard(
            autovalidateMode: autovalidateMode,
            formKey: formKey,
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(
            height: 50,
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Custombutton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();
                  log('pay');
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return const ThankYouScreen();
                      },
                    ),
                  );
                } else {
                  autovalidateMode = AutovalidateMode.always;
                  setState(() {});
                }
              },
              title: 'Pay',
            ),
          ),
        ),
      ],
    );
  }
}
