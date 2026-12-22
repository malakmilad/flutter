import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class StudioModels {
  List<StudioModel> studios = [];
  StudioModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      studios.add(StudioModel.fromJson(element));
    }
  }
}

class StudioModel {
  int? id;
  String? title;
  String? title_ar;
  String? content;
  String? content_ar;
  String? image;
  String? sound;
  String? ismain;
  String? order;
  DateTime? created_at;
  DateTime? updated_at;

  StudioModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    title_ar = json['title_ar'];
    content = json['content'];
    content_ar = json['content_ar'];
    image = BASE_URL_IMAGES_UPLOADS + STUDIO_PATH + json['image'];
    sound = BASE_URL_SOUND_UPLOADS + SOUND_STUDIO_PATH + json['sound'];
    ismain = json['ismain'];
    order = json['order'];
    created_at = DateTime.parse(json['created_at']);
    updated_at = DateTime.parse(json['updated_at']);
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['content'] = this.content;
    data['title_ar'] = this.title_ar;
    data['content_ar'] = this.content_ar;
    data['image'] = this.image;
    data['sound'] = this.sound;
    data['ismain'] = this.ismain;
    data['order'] = this.order;
    data['created_at'] = this.created_at;
    data['updated_at'] = this.updated_at;
    return data;
  }
}
