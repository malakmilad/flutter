import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class RoomsModels {
  List<RoomModel> rooms = [];
  RoomsModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      rooms.add(RoomModel.fromJson(element));
    }
  }
}

class RoomModel {
  int? id;
  String? title;
  String? title_ar;
  String? content;
  String? content_ar;
  String? image;
  String? price;
  String? type;
  String? order;
  String? created_at;
  String? updated_at;

  RoomModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    title_ar = json['title_ar'];
    content = json['content'];
    content_ar = json['content_ar'];
    image = BASE_URL_IMAGES_UPLOADS + ROOM_PATH + json['image'];
    type = json['type'];
    price = json['price'];
    order = json['order'];
    created_at = json['created_at'];
    updated_at = json['updated_at'];
  }
}
