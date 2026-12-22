class CategoryModel {
  String? name;
  String? image;
  CategoryModel({required this.name, required this.image});
  factory CategoryModel.fromjson(json) {
    return CategoryModel(
      name: json['name'],
      image: json['image'],
    );
  }
}
