import 'package:bloc_cubit/screens/home_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BlocCubit());
}

class BlocCubit extends StatelessWidget {
  const BlocCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
      },
      initialRoute: HomeScreen.routeName,
    );
  }
}
