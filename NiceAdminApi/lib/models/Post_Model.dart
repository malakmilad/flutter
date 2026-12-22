class PostModel {
  String? title;
  String? content;
  String? image;
  PostModel({
    required this.title,
    required this.content,
    required this.image,
  });
  factory PostModel.fromjson(json) {
    return PostModel(
      title: json['title'],
      content: json['content'],
      image: json['image'],
    );
  }
}
