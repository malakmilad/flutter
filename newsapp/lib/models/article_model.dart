class ArticleModel {
  final String? image;
  final String? title;
  final String? subtitle;
  // final Source? source;
  ArticleModel({
    // required this.source,
    required this.image,
    required this.title,
    required this.subtitle,
  });
  factory ArticleModel.fromjson(json) {
    return ArticleModel(
      image: json['urlToImage'],
      title: json['title'],
      subtitle: json['description'],
    );
  }
}

class Source {
  String id;
  String name;
  Source({required this.id, required this.name});
}
