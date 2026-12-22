import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/order/order_details.dart';
import 'package:flutter_api_wordpress/services/woocommerce/order/cubit/order_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderListScreen extends StatelessWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My order'),
      ),
      body: BlocProvider(
        create: (context) => OrderCubit()..getOrder(customer: 4),
        child: BlocConsumer<OrderCubit, OrderState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = OrderCubit.get(context);
            return cubit.orderModels != null
                ? ListView.builder(
                    itemCount: cubit.orderModels!.orders.length,
                    itemBuilder: (BuildContext context, index) {
                      var order = cubit.orderModels!.orders[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          width: double.infinity,
                          height: 150,
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              children: [
                                Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const Text('Order id'),
                                        Text('${order.id}'),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Order Date'),
                                        Text(
                                            '${order.dateCreated!.month}/${order.dateCreated!.day}/${order.dateCreated!.year}'),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: TextButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      OrderDetails(
                                                    order: order,
                                                  ),
                                                ),
                                              );
                                            },
                                            child: const Text(
                                              'Order Details',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )
                : const Center(
                    child: CircularProgressIndicator(),
                  );
          },
        ),
      ),
    );
  }
}
