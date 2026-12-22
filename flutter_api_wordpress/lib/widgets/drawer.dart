import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/auth/login_screen.dart';
import 'package:flutter_api_wordpress/screens/category/category_screen.dart';
import 'package:flutter_api_wordpress/screens/post/posts_screen.dart';
import 'package:flutter_api_wordpress/services/auth/cubit/auth_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthCubit(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          return Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                  ),
                  child: Center(child: Text('E-Commerce')),
                ),
                ListTile(
                  title: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Login'),
                      SizedBox(
                        width: 50,
                      ),
                      Icon(Icons.login),
                    ],
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, LoginScreen.name);
                  },
                ),
                ListTile(
                  title: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Post'),
                      SizedBox(
                        width: 50,
                      ),
                      Icon(Icons.post_add_outlined),
                    ],
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, PostScreen.name);
                  },
                ),
                ListTile(
                  title: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Category'),
                      SizedBox(
                        width: 50,
                      ),
                      Icon(Icons.category),
                    ],
                  ),
                  onTap: () {
                    Navigator.pushNamed(context, CategoryScreen.name);
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
