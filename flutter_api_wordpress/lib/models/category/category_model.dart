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
  Links? links;
  CategoryModel({
    required this.id,
    required this.name,
    required this.links,
  });
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      links: json['_links'] != null ? Links.fromJson(json['_links']) : null,
    );
  }
}

class Links {
  List<WpPostType>? wpPostType;
  Links({
    required this.wpPostType,
  });
  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      wpPostType: (json['wp:post_type'] as List<dynamic>?)
          ?.map((e) => WpPostType.fromJson(e))
          .toList(),
    );
  }
}

class WpPostType {
  String? href;
  WpPostType({
    required this.href,
  });
  factory WpPostType.fromJson(Map<String, dynamic> json) {
    return WpPostType(
      href: json['href'],
    );
  }
}
