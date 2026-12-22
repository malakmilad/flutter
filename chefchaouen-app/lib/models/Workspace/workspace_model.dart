import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class WorkSpaceModels {
  List<WorkSpaceModel> workspaces = [];
  WorkSpaceModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      workspaces.add(WorkSpaceModel.fromJson(element));
    }
  }
}

class WorkSpaceModel {
  int? id;
  String? title;
  String? title_ar;
  String? price;
  String? capacity;
  String? area;
  String? content;
  String? content_ar;
  List<String>? image;
  String? ismain;
  String? order;
  DateTime? created_at;
  DateTime? updated_at;

  WorkSpaceModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    title_ar = json['title_ar'];
    price = json['price'];
    capacity = json['capacity'];
    area = json['area'];
    content = json['content'];
    content_ar = json['content_ar'];
    image = json['image'].cast<String>();

    // image = BASE_URL_IMAGES_UPLOADS + WORKSPACE_PATH + json['image'];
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
    data['area'] = this.area;
    data['capacity'] = this.capacity;
    data['image'] = this.image;
    data['price'] = this.price;
    data['ismain'] = this.ismain;
    data['order'] = this.order;
    data['created_at'] = this.created_at;
    data['updated_at'] = this.updated_at;
    return data;
  }
}
