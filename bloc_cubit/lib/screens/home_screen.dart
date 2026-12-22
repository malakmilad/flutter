import 'package:bloc_cubit/bloc/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static String routeName = 'HomeScreen';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => CounterCubit(),
      child: BlocConsumer<CounterCubit, CounterState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = CounterCubit.get(context);
          return Scaffold(
            drawer: const Drawer(
              child: DrawerHeader(
                child: Text('cubit app'),
              ),
            ),
            appBar: AppBar(
              title: const Text('Home Page'),
            ),
            body: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      cubit.counterADD();
                    },
                    icon: const Icon(Icons.add),
                  ),
                  Text(
                    '${cubit.number}',
                    style: const TextStyle(
                      fontSize: 50,
                      color: Colors.blue,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      cubit.counterRemove();
                    },
                    icon: const Icon(Icons.remove),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
