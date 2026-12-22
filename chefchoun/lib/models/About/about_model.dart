import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class AboutModels {
  List<AboutModel> about = [];
  AboutModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      about.add(AboutModel.fromJson(element));
    }
  }
}


class AboutModel {
  int? id;
  String? title;
  String? title_ar;
  String? content;
  String? content_ar;
  String? image;
  DateTime? createdAt;
  DateTime? updatedAt;

  AboutModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    title_ar = json['title_ar'];
    content = json['content'];
    content_ar = json['content_ar'];
    image = BASE_URL_IMAGES_UPLOADS + ABOUT_PATH + json['image'];
    createdAt = DateTime.parse(json['created_at']);
    updatedAt = DateTime.parse(json['updated_at']);
  }
}
