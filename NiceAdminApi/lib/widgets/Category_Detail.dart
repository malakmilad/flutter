import 'package:flutter/material.dart';
import 'package:niceadminapi/build/Post_Build.dart';
import 'package:niceadminapi/models/Category_Model.dart';
import 'package:niceadminapi/pages/Category_Page.dart';
import 'package:niceadminapi/widgets/Post_Detail.dart';
import 'package:niceadminapi/widgets/Post_List_View.dart';

class CategoryDetail extends StatelessWidget {
  const CategoryDetail({super.key, required this.categoryModel});
  final CategoryModel categoryModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: () {
      //   Navigator.of(context).push(
      //     MaterialPageRoute(
      //       builder: (context) {
      //         return PostDetail(category: categoryModel.name!);
      //       },
      //     ),
      //   );
      // },
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Container(
          height: 85,
          width: 170,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                  categoryModel.image ?? ''), // Use NetworkImage here
              fit: BoxFit.fill,
            ),
            // color: Colors.amberAccent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              categoryModel.name ?? '',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
