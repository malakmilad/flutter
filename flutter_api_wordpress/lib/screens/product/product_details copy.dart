import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/models/woocommerce/product/product_model.dart';
import 'package:flutter_api_wordpress/services/woocommerce/cart/cubit/cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key, required this.productModel});
  final ProductModel productModel;
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int quantity = 1;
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

  var selectedValue;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Product Details'),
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
      ),
      body: BlocProvider(
        create: (context) => CartCubit(),
        child: BlocConsumer<CartCubit, CartState>(
          listener: (context, state) {},
          builder: (context, state) {
            var cubit = CartCubit.get(context);
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Center(
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            '${widget.productModel.image}',
                            fit: BoxFit.cover,
                            height: 200,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Text(
                        '${widget.productModel.name}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // FutureBuilder<List<VariableProduct>>(
                          //   future: getVariable(),
                          //   builder: (context, snapshot) {
                          //     if (snapshot.hasData) {
                          //       return Row(
                          //         children: [
                          //           SizedBox(
                          //             width: 130,
                          //             child: DropdownButton(
                          //               value: selectedValue,
                          //               dropdownColor: Colors.blue[100],
                          //               isExpanded: true,
                          //               hint: const Text("Select A Color"),
                          //               items: snapshot.data!.map((e) {
                          //                 return DropdownMenuItem(
                          //                   value: '${e.attributes[0].name}',
                          //                   child:
                          //                       Text('${e.attributes[0].name}'),
                          //                 );
                          //               }).toList(), // Change this to toList()
                          //               onChanged: (value) {
                          //                 setState(() {
                          //                   selectedValue = value;
                          //                 });
                          //               },
                          //             ),
                          //           ),
                          //         ],
                          //       );
                          //     } else if (snapshot.hasError) {
                          //       // Add this block for error handling
                          //       return Text("Error: ${snapshot.error}");
                          //     } else {
                          //       return const CircularProgressIndicator();
                          //     }
                          //   },
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'E${widget.productModel.price}',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.blue,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 100,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        height: 50,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 25,
                              height: 25,
                              child: FloatingActionButton(
                                heroTag: null,
                                backgroundColor: Colors.grey[400],
                                onPressed: remove,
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
                                color: Colors.white,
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
                      TextButton(
                        onPressed: () {
                          cubit.addToCart(
                            userId: 3,
                            products: [
                              {
                                'product_id': widget.productModel.id,
                                'quantity': quantity,
                              }
                            ],
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          width: 150,
                          height: 50,
                          child: const Center(
                            child: Text(
                              'Add to Your cards',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 10,
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Product Details',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 10,
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${widget.productModel.description}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 10,
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${widget.productModel.date!.day}/${widget.productModel.date!.month}/${widget.productModel.date!.year}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
