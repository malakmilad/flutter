import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/models/woocommerce/product/product_model.dart';
import 'package:flutter_api_wordpress/screens/product/product_details.dart';

import '../../models/services/productService.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, this.category});
  static String name = 'ProductScreen';
  final int? category;
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int currentPage = 1;
  String currentSearch = "";
  int currentPerPage = 3;
  List<ProductModel> productList = [];
  bool isLoading = true;
  int? currentCategory;

  loadProducts() async {
    List<ProductModel> currentProductList = [];
    currentProductList = await getAllProduct(
      page: currentPage,
      per_page: currentPerPage,
      search: currentSearch,
      category: widget.category,
    );
    setState(() {
      productList.addAll(currentProductList);
      isLoading = false;
    });
  }

  searchProduct() async {
    List<ProductModel> currentProductList = [];
    currentPage = 1;
    currentProductList = await getAllProduct(
      page: currentPage,
      per_page: currentPerPage,
      search: currentSearch,
      category: widget.category,
    );
    setState(() {
      productList = currentProductList;
      isLoading = false;
      currentPage = 1;
    });
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Products'),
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
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 10,
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onSubmitted: (value) {
                setState(() {
                  currentSearch = value;
                  searchProduct();
                });
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 5,
                childAspectRatio: 0.75,
              ),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                var product = productList[index];
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDetails(productModel: product),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 150,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              '${product.image}',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              '${product.name}',
                              style: const TextStyle(color: Colors.blue),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text(
                                  'E${product.oldPrice}',
                                  style: const TextStyle(color: Colors.red),
                                ),
                                Text(
                                  'E${product.price}',
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                currentPage += 1;
                loadProducts();
              });
            },
            child: const Text('Load Products'),
          ),
        ],
      ),
    );
  }
}
