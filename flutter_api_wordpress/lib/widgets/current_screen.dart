import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/cart/cart_screen.dart';
import 'package:flutter_api_wordpress/screens/favourite/favourite_screen.dart';
import 'package:flutter_api_wordpress/screens/home_screen.dart';
import 'package:flutter_api_wordpress/screens/main_screen.dart';
import 'package:flutter_api_wordpress/screens/profile/profile_screen.dart';

class CurrentScreen extends StatelessWidget {
  final int currentIndex;
  const CurrentScreen({
    super.key,
    required this.currentIndex,
  });
  @override
  Widget build(BuildContext context) {
    switch (currentIndex) {
      case 0:
        return const HomeScreen(); // Replace with the actual Store screen widget
      case 1:
        return const CartScreen(); // Replace with the actual Cart screen widget
      case 2:
        return const FavoriteScreen(); // Replace with the actual Favorite screen widget
      case 3:
        return const ProfileScreen(); // Replace with the actual Profile screen widget
      default:
        return const MainScreen(); // Return an empty container or some default screen
    }
  }
}
