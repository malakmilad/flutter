import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:niceadminapi/models/Category_Model.dart';
import 'package:niceadminapi/services/Category_Service.dart';
import 'package:niceadminapi/widgets/Category_List_view.dart';

class CategoryBuilder extends StatefulWidget {
  const CategoryBuilder({super.key});
  @override
  State<CategoryBuilder> createState() => _CategoryBuilderState();
}

class _CategoryBuilderState extends State<CategoryBuilder> {
  late Future<List<CategoryModel>> future;
  void initState() {
    super.initState();
    future = CategoryService(Dio()).getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CategoryModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return CategoryListView(categories: snapshot.data!);
        } else if (snapshot.hasError) {
          return const SliverToBoxAdapter(
            child: Text('oops  was an error, try later'),
          );
        } else {
          return const SliverToBoxAdapter(
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
      },
    );
  }
}
