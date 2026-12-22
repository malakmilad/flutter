class PostModels {
  List<PostModel> posts = [];

  PostModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      posts.add(PostModel.fromJson(element));
    }
  }
}

class PostModel {
  int? id;
  DateTime? date;
  String? title;
  String? content;
  String? location;
  Embedded embedded;
  PostModel({
    required this.id,
    required this.date,
    required this.title,
    required this.content,
    required this.location,
    required this.embedded,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      date: DateTime.parse(json['date']),
      title: json['title']['rendered'],
      content: json['content']['rendered'],
      location: json['acf']['location'],
      embedded: Embedded.fromJson(json['_embedded']),
    );
  }
}

class Embedded {
  List<WpFeaturedmedia> wpFeaturedmedia;
  Embedded({
    required this.wpFeaturedmedia,
  });

  factory Embedded.fromJson(Map<String, dynamic> json) {
    return Embedded(
      wpFeaturedmedia: (json['wp:featuredmedia'] as List<dynamic>? ?? [])
          .map((media) => WpFeaturedmedia.fromJson(media))
          .toList(),
    );
  }
}

class WpFeaturedmedia {
  String sourceUrl;

  WpFeaturedmedia({
    required this.sourceUrl,
  });

  factory WpFeaturedmedia.fromJson(Map<String, dynamic> json) {
    return WpFeaturedmedia(
      sourceUrl: json['source_url'],
    );
  }
}
