import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class TripeModels {
  List<TripeModel> trips = [];
  TripeModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      trips.add(TripeModel.fromJson(element));
    }
  }
}

class TripeModel {
  int? id;
  String? title;
  String? title_ar;
  String? content;
  String? content_ar;
  String? image;
  String? ismain;
  String? start;
  String? end;
  String? price;
  String? lat;
  String? lng;
  String? order;
  String? gatheringTime;
  String? leavingTime;
  DateTime? created_at;
  DateTime? updated_at;
  List<GalleryModel> gallery = [];
  TripeModel();
  TripeModel.fromModel(TripeModel json) {
    id = json.id;
    title = json.title;
    title_ar = json.title_ar;
    content = json.content;
    content_ar = json.content_ar;
    image = json.image;
    ismain = json.ismain;
    start = json.start;
    end = json.end;
    price = json.price;
    lat = json.lat;
    lng = json.lng;
    order = json.order;
    gatheringTime = json.gatheringTime;
    leavingTime = json.leavingTime;
    created_at = json.created_at;
    updated_at = json.updated_at;
    gallery = json.gallery;
  }
  TripeModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    title_ar = json['title_ar'];
    content = json['content'];
    content_ar = json['content_ar'];
    image = BASE_URL_IMAGES_UPLOADS + TRIPE_PATH + json['image'];
    ismain = json['ismain'];
    start = json['start'];
    end = json['end'];
    price = json['price'];
    lat = json['lat'];
    lng = json['lng'];
    order = json['order'];
    gatheringTime = json['gathering_time'];
    leavingTime = json['leaving_time'];
    created_at = DateTime.parse(json['created_at']);
    updated_at = DateTime.parse(json['updated_at']);
    for (var el in json['gallery']) {
      gallery.add(GalleryModel.fromJson(el));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['content'] = this.content;
    data['title_ar'] = this.title_ar;
    data['content_ar'] = this.content_ar;
    data['image'] = this.image;
    data['ismain'] = this.ismain;
    data['start'] = this.start;
    data['end'] = this.end;
    data['price'] = this.price;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['order'] = this.order;
    data['gathering_time'] = this.gatheringTime;
    data['leaving_time'] = this.leavingTime;
    data['created_at'] = this.created_at;
    data['updated_at'] = this.updated_at;
    if (this.gallery != null) {
      data['gallery'] = this.gallery.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GalleryModel {
  int? id;
  String? trip_id;
  String? image;
  String? order;
  DateTime? created_at;
  DateTime? updated_at;

  GalleryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trip_id = json['trip_id'];
    image = BASE_URL_IMAGES_UPLOADS + TRIPE_PATH + json['image'];
    order = json['order'];
    created_at = DateTime.parse(json['created_at']);
    updated_at = DateTime.parse(json['updated_at']);
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['trip_id'] = this.trip_id;
    data['image'] = this.image;
    data['order'] = this.order;
    data['created_at'] = this.created_at;
    data['updated_at'] = this.updated_at;
    return data;
  }
}
