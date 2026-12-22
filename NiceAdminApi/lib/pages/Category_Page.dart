import 'package:flutter/material.dart';
import 'package:niceadminapi/build/Post_Build.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          PostBuilder(
            category: category,
          ),
        ],
      ),
    );
  }
}
