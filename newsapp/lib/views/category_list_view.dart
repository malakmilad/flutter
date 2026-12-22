import 'package:flutter/material.dart';
import 'package:newsapp/models/category_model.dart';
import 'package:newsapp/widgets/category_card.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key});
  final List<CategoryModel> categories = const [
    CategoryModel(image: 'assets/business.avif', name: 'business'),
    CategoryModel(image: 'assets/entertaiment.avif', name: 'entertainment'),
    CategoryModel(image: 'assets/general.avif', name: 'general'),
    CategoryModel(image: 'assets/health.avif', name: 'health'),
    CategoryModel(image: 'assets/science.avif', name: 'science'),
    CategoryModel(image: 'assets/sports.avif', name: 'sports'),
    CategoryModel(image: 'assets/technology.jpeg', name: 'technology'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          itemBuilder: (context, index) {
            return CategoryCard(
              category: categories[index],
            );
          }),
    );
  }
}
