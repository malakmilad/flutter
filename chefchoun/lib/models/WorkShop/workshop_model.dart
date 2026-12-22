import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class WorkShopModels {
  List<WorkShopModel> list = [];
  WorkShopModels.fromArray(List<dynamic> data) {
    for (var element in data) {
      list.add(WorkShopModel.fromJson(element));
    }
  }
}

class WorkShopModel {
  int? id;
  String? title;
  String? content;
  String? titleAr;
  String? start;
  String? contentAr;
  String? image;
  String? location;
  String? locationAr;
  DateTime? createdAt;
  DateTime? updatedAt;

  WorkShopModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    titleAr = json['title_ar'];
    start = json['date'];
    contentAr = json['content_ar'];
    image = BASE_URL_IMAGES_UPLOADS + WORKSHOP_PATH + json['image'];
    location = json['location'];
    locationAr = json['location_ar'];
    createdAt = DateTime.parse(json['created_at']);
    updatedAt = DateTime.parse(json['updated_at']);
  }
}
