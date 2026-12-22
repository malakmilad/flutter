import 'package:flutter/material.dart';
import 'package:niceadminapi/build/Category_Build.dart';
import 'package:niceadminapi/build/Post_Build.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.black,
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Nice',
              style: TextStyle(color: Colors.blue),
            ),
            Text(
              'Admin',
            ),
            Text(
              'Api',
              style: TextStyle(color: Colors.blue),
            ),
          ],
        ),
      ),
      body: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CustomScrollView(
            physics: BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: CategoryBuilder(),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 32,
                ),
              ),
              PostBuilder(category: 'business')
            ],
          )),
    );
  }
}
