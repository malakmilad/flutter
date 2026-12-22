import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/checkout/verify_Address.dart';
import 'package:flutter_api_wordpress/services/woocommerce/cart/cubit/cart_cubit.dart';
import 'package:flutter_api_wordpress/services/woocommerce/customer/cubit/customer_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int quantity = 0;

  double totalPrice = 0;

  void incrementCounter() {
    setState(() {
      quantity++;
    });
  }

  void remove() {
    setState(() {
      quantity--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CartCubit()..getCartItems(userId: 3),
      child: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = CartCubit.get(context);
          return Column(
            children: [
              Text('${cubit.totalSalePrice}'),
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: cubit.cartItem?.data.length ?? 0,
                  itemBuilder: (context, index) {
                    var cart = cubit.cartItem!.data[index];
                    var qty = cubit.cartItem!.data[index].qty;
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Container(
                        color: Colors.grey[200],
                        // height: 150,
                        child: Row(
                          children: [
                            ClipRRect(
                              child: Image.network(
                                '${cart.thumbnail}',
                                width: 100,
                                height: 150,
                              ),
                            ),
                            const SizedBox(
                              width: 16,
                            ),
                            Column(
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      '${cart.productName}',
                                      style: const TextStyle(
                                        color: Colors.blue,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Text('E${cart.productSalePrice}'),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        cubit.remove(
                                          productId: cart.productId,
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius:
                                              BorderRadius.circular(50),
                                        ),
                                        width: 100,
                                        height: 50,
                                        child: const Center(
                                          child: Text(
                                            'remove',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 30),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: FloatingActionButton(
                                      heroTag: null,
                                      backgroundColor: Colors.grey[400],
                                      onPressed: () {
                                        setState(() {});
                                      },
                                      child: const Icon(
                                        Icons.remove,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Text(
                                    '$quantity',
                                    style: const TextStyle(
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: FloatingActionButton(
                                      heroTag: null,
                                      backgroundColor: Colors.grey[400],
                                      onPressed: incrementCounter,
                                      tooltip: 'Increment',
                                      child: const Icon(
                                        Icons.add,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return BlocProvider(
                                create: (context) => CustomerCubit(),
                                child: const VerifyAddress(),
                              );
                            },
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        width: 100,
                        height: 50,
                        child: const Center(
                          child: Text(
                            'checkOut >',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
