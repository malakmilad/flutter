class CourseModels {
  List<CourseModel> courses = [];
  CourseModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      courses.add(CourseModel.fromJson(element));
    }
  }
}

class CourseModel {
  int? id;
  String? title;
  String? title_ar;
  String? content;
  String? content_ar;
  String? location_ar;
  String? location;
  String? instructor;
  String? hours;
  String? price;
  String? image;
  String? ismain;
  String? order;
  DateTime? created_at;
  DateTime? updated_at;
  String? ischat;

  CourseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    title_ar = json['title_ar'];
    content = json['content'];
    content_ar = json['content_ar'];
    location_ar = json['location_ar'];
    location = json['location'];
    instructor = json['instructor'];
    hours = json['hours'];
    price = json['price'];
    image = json['image'];
    ismain = json['ismain'];
    order = json['order'];
    ischat = json['ischat'];

    created_at = DateTime.parse(json['created_at']);
    updated_at = DateTime.parse(json['updated_at']);
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['title_ar'] = this.title_ar;
    data['content'] = this.content;
    data['content_ar'] = this.content_ar;
    data['location_ar'] = this.location_ar;
    data['instructor'] = this.instructor;
    data['hours'] = this.hours;
    data['price'] = this.price;
    data['image'] = this.image;
    data['location'] = this.location;
    data['ismain'] = this.ismain;
    data['ischat'] = this.ischat;
    data['order'] = this.order;
    data['created_at'] = this.created_at;
    data['updated_at'] = this.updated_at;
    return data;
  }
}
