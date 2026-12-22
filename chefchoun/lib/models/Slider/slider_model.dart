import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class SliderModels {
  List<SliderModel> sliders = [];
  SliderModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      sliders.add(SliderModel.fromJson(element));
    }
  }
}

class SliderModel {
  int? id;
  String? title;
  String? content;
  String? file;
  String? order;
  DateTime? created_at;
  DateTime? updated_at;

  SliderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    content = json['content'];
    file = BASE_URL_IMAGES_UPLOADS + SLIDER_PATH + json['file'];
    order = json['order'];
    created_at = DateTime.parse(json['created_at']);
    updated_at = DateTime.parse(json['updated_at']);
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['content'] = this.content;
    data['file'] = this.file;
    data['order'] = this.order;
    data['created_at'] = this.created_at;
    data['updated_at'] = this.updated_at;
    return data;
  }
}
