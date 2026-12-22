import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/product/product_screen.dart';
import 'package:flutter_api_wordpress/widgets/Image_slider.dart';
import 'package:flutter_api_wordpress/widgets/category_list_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static String name = 'Home Screen';
  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        Column(
          children: [
            Column(
              children: [
                Container(
                  height: 200,
                  color: Colors.red,
                  child: const ImageSlider(
                    images: [
                      "https://images.pexels.com/photos/3944405/pexels-photo-3944405.jpeg",
                      "https://images.pexels.com/photos/5632402/pexels-photo-5632402.jpeg"
                    ],
                  ),
                ),
              ],
            ),
            const Column(
              children: [
                Text(
                  'All Categories',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: CategoryListView(),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'product offer',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProductScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'view all product->',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  height: 200,
                  color: Colors.blue,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
