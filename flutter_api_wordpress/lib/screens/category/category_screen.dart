import 'package:flutter/material.dart';
import 'package:flutter_api_wordpress/screens/category/category_details.dart';
import 'package:flutter_api_wordpress/services/category/cubit/category_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});
  static String name = 'CategoryScreen';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryCubit()..getAllCategories(),
      child: BlocConsumer<CategoryCubit, CategoryState>(
        listener: (context, state) {},
        builder: (context, state) {
          var cubit = CategoryCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: const Text('category'),
            ),
            body: state is CategoryLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Colors.red,
                      backgroundColor: Colors.black,
                    ),
                  )
                : ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: cubit.categoriesModel?.categories.length ?? 0,
                    itemBuilder: (context, index) {
                      var category = cubit.categoriesModel!.categories[index];
                      var href = category.links?.wpPostType?.first.href;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => CategoryDetails(
                                      href: href,
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: Colors.red,
                                ),
                                width: 100,
                                height: 100,
                                child: Center(
                                  child: Text(
                                    '${category.name}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          );
        },
      ),
    );
  }
}
