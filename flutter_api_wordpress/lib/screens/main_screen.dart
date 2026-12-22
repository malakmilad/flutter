import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/order/order_list.dart';
import 'package:flutter_api_wordpress/services/woocommerce/category/cubit/category_cubit.dart';
import 'package:flutter_api_wordpress/widgets/current_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  static String name = 'MainScreen';

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryCubit()..getAllCategories(),
      child: BlocConsumer<CategoryCubit, CategoryState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              elevation: 0,
              backgroundColor: Colors.white,
              title: const Text(
                'Ecommerce',
                style: TextStyle(
                  color: Colors.black,
                ),
              ),
              actions: [
                const Icon(
                  Icons.notifications_none,
                  color: Colors.black,
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OrderListScreen(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.shopping_cart,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
            bottomNavigationBar: BottomNavigationBar(
              elevation: 0,
              unselectedItemColor: Colors.black,
              type: BottomNavigationBarType.shifting,
              selectedItemColor: Colors.red,
              currentIndex: index,
              onTap: (value) {
                setState(() {
                  index = value;
                });
              },
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.shop),
                  label: 'Store',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.badge),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_outline),
                  label: 'favorite',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.account_box),
                  label: 'profile',
                ),
              ],
            ),
            body: CurrentScreen(
              currentIndex: index,
            ),
          );
        },
      ),
    );
  }
}
