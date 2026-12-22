class ProductsModel {
  List<ProductModel> products = [];
  ProductsModel.fromArray(List<dynamic> list) {
    for (var element in list) {
      products.add(ProductModel.fromJson(element));
    }
  }
}

class ProductModel {
  int? id;
  String? name;
  DateTime? date;
  String? description;
  String? price;
  String? oldPrice;
  int? rating;
  String? image;
  String? status;
  ProductModel({
    required this.id,
    required this.name,
    required this.date,
    required this.description,
    required this.price,
    required this.oldPrice,
    required this.rating,
    required this.image,
    required this.status,
  });
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      date: DateTime.parse(json['date_created']),
      description: json['description'],
      price: json['price'],
      oldPrice: json['regular_price'],
      rating: json['rating_count'],
      image: json['images'][0]['src'],
      status: json['stock_status'],
    );
  }
}
