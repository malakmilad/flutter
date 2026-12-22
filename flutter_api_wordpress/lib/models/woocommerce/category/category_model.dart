class CategoriesModel {
  List<CategoryModel> categories = [];
  CategoriesModel.fromArray(List<dynamic> list) {
    for (var element in list) {
      categories.add(CategoryModel.fromJson(element));
    }
  }
}

class CategoryModel {
  int? id;
  String? name;
  String? image;
  int? count;
  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.count,
  });
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      image: json['image'] != null ? json['image']['src'] : 'default_image_url',
      count: json['count'],
    );
  }
}
