class CategoryModel {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  final RatingModel rating;
  CategoryModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
  });
  factory CategoryModel.fromjson(json) {
    return CategoryModel(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: RatingModel.fromjson(
        json['rating'],
      ),
    );
  }
}

class RatingModel {
  double? rate;
  int? count;
  RatingModel({
    required this.rate,
    required this.count,
  });
  factory RatingModel.fromjson(json) {
    return RatingModel(
      rate: json['rate'],
      count: json['count'],
    );
  }
}
