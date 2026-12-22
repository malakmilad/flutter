import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/auth/forget_screen.dart';
import 'package:flutter_api_wordpress/screens/auth/reset_screen.dart';
import 'package:flutter_api_wordpress/screens/category/category_screen.dart';
import 'package:flutter_api_wordpress/screens/home_screen.dart';
import 'package:flutter_api_wordpress/screens/auth/login_screen.dart';
import 'package:flutter_api_wordpress/screens/auth/register_screen.dart';
import 'package:flutter_api_wordpress/screens/main_screen.dart';
import 'package:flutter_api_wordpress/screens/post/posts_screen.dart';
import 'package:flutter_api_wordpress/screens/product/product_screen.dart';

void main() async {
  runApp(const Ecommerce());
}

class Ecommerce extends StatelessWidget {
  const Ecommerce({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        RegisterScreen.name: (context) => const RegisterScreen(),
        LoginScreen.name: (context) => const LoginScreen(),
        HomeScreen.name: (context) => const HomeScreen(),
        ForgetPasswordScreen.name: (context) => const ForgetPasswordScreen(),
        ResetScreen.name: (context) => const ResetScreen(),
        MainScreen.name: (context) => const MainScreen(),
        PostScreen.name: (context) => const PostScreen(),
        CategoryScreen.name: (context) => const CategoryScreen(),
        ProductScreen.name: (context) => const ProductScreen(),
      },
      initialRoute: MainScreen.name,
    );
  }
}
