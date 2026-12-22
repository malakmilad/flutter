import 'package:flutter/material.dart';
import 'package:niceadminapi/models/Category_Model.dart';
import 'package:niceadminapi/widgets/Category_Detail.dart';

class CategoryListView extends StatelessWidget {
  const CategoryListView({super.key, required this.categories});
  final List<CategoryModel> categories;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryDetail(
            categoryModel: categories[index],
          );
        },
      ),
    );
  }
}
