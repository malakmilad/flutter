import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/models/services/variationService.dart';
import 'package:flutter_api_wordpress/models/varibles/variable.dart';
import 'package:flutter_api_wordpress/models/woocommerce/product/product_model.dart';
import 'package:flutter_api_wordpress/services/woocommerce/cart/cubit/cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({
    super.key,
    required this.productModel,
  });
  final ProductModel productModel;

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int quantity = 1;
  void add() {
    setState(() {
      quantity++;
    });
  }

  void remove() {
    setState(() {
      quantity--;
    });
  }

  String? selectedColor;
  String? selectedSize;
  List<VariableProduct> filteredProducts = [];
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    await getVariable(
      productId: widget.productModel.id,
    );
    getUniqueColorOptions();
    getUniqueSizeOptions();
    updateFilteredProducts();
  }

  void updateFilteredProducts() {
    filteredProducts = getFilteredProducts(
      selectedColor ?? '',
      selectedSize ?? '',
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    updateFilteredProducts();
    return BlocProvider(
      create: (context) => CartCubit(),
      child: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = CartCubit.get(context);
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
            body: Column(
              children: [
                Column(
                  children: [
                    Center(
                      child: Image.network(
                        '${widget.productModel.image}',
                        fit: BoxFit.cover,
                        height: 200,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      '${widget.productModel.name}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Column(
                      children: [
                        DropdownButton<String>(
                          value: selectedColor,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedColor = newValue!;
                            });
                          },
                          items: uniqueColorOptions
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          hint: const Text('Select Color'),
                        ),
                        DropdownButton<String>(
                          value: selectedSize,
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedSize = newValue!;
                            });
                          },
                          items: uniqueSizeOptions
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          hint: const Text('Select Size'),
                        ),
                      ],
                    ),
                    for (var product in filteredProducts)
                      Text(
                        'E${product.price}',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.blue,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      width: 120,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      height: 50,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            onPressed: remove,
                            icon: const Icon(
                              Icons.remove,
                              color: Colors.white,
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
                          IconButton(
                            onPressed: add,
                            icon: const Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          width: 130,
                          height: 50,
                          child: Center(
                            child: TextButton(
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
                              child: const Text(
                                'Add to Your cards',
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(
                  height: 16,
                ),
                const Row(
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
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
              ],
            ),
          );
        },
      ),
    );
  }
}
