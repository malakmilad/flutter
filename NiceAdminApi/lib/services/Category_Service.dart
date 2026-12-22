import 'package:dio/dio.dart';
import 'package:niceadminapi/models/Category_Model.dart';

class CategoryService {
  final Dio dio;
  CategoryService(this.dio);
  Future<List<CategoryModel>> getCategories() async {
    try {
      final categoryResponse = await dio
          .get('https://malak.beyond-creation.net/NiceAdminApi/api/category');
      Map<String, dynamic> categoryData = categoryResponse.data;
      List<dynamic> categories = categoryData['categories'];
      List<CategoryModel> categoryList = [];
      for (var category in categories) {
        CategoryModel categoryModel = CategoryModel.fromjson(category);
        categoryList.add(categoryModel);
      }
      return categoryList;
    } catch (e) {
      return [];
    }
  }
}
