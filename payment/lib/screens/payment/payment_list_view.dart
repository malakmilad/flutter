import 'package:flutter/material.dart';
import 'package:payment/screens/payment/payment_method_item.dart';

class PaymentMethodList extends StatefulWidget {
  const PaymentMethodList({
    super.key,
  });

  @override
  State<PaymentMethodList> createState() => _PaymentMethodListState();
}

class _PaymentMethodListState extends State<PaymentMethodList> {
  final List<String> paymentMethodsItem = const [
    'assets/images/SVGRepo_iconCarrier.png',
    'assets/images/Group.png',
    'assets/images/iphone.png',
  ];
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.builder(
        itemCount: paymentMethodsItem.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: GestureDetector(
              onTap: () {
                activeIndex = index;
                setState(() {});
              },
              child: PaymentMethodItem(
                isActive: activeIndex == index,
                image: paymentMethodsItem[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
