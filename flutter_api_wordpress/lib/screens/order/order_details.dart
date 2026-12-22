import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_api_wordpress/models/order/order_model.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({
    super.key,
    required this.order,
  });
  final OrderModel? order;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('details'),
      ),
      body: Container(
        child: Text('${order!.id}'),
      ),
    );
  }
}
