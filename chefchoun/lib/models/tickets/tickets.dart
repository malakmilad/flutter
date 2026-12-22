import 'package:chefchaoun_app/Shared/Network/Remot/end_points.dart';

class TicketModels {
  List<TicketModel> tickets = [];
  TicketModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      tickets.add(TicketModel.fromJson(element));
    }
  }
}

class TicketModel {
  int? id;
  String? tripId;
  String? userId;
  String? price;
  String? image;
  String? title;
  String? titleAr;
  String? serial;
  String? qrcode;
  String? createdAt;
  String? updatedAt;

  TicketModel(
      {this.id,
      this.tripId,
      this.userId,
      this.price,
      this.image,
      this.title,
      this.titleAr,
      this.serial,
      this.qrcode,
      this.createdAt,
      this.updatedAt});

  TicketModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tripId = json['trip_id'];
    userId = json['user_id'];
    price = json['price'];
    image = json['image'];
    title = json['title'];
    titleAr = json['title_ar'];
    serial = json['serial'];
    qrcode = json['qrcode'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['trip_id'] = this.tripId;
    data['user_id'] = this.userId;
    data['price'] = this.price;
    data['image'] = this.image;
    data['title'] = this.title;
    data['title_ar'] = this.titleAr;
    data['serial'] = this.serial;
    data['qrcode'] = this.qrcode;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
