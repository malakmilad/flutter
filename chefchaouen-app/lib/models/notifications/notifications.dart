class NotifyModels {
  List<NotifyModel> notify = [];
  NotifyModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      notify.add(NotifyModel.fromJson(element));
    }
  }
}

class NotifyModel {
  int? id;
  String? sender_id;
  String? user_id;
  String? isread;
  String? title;
  String? content;
  String? title_ar;
  String? content_ar;
  String? created_at;
  String? updated_at;

  NotifyModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sender_id = json['sender_id'];
    isread = json['isread'];
    content = json['content'];
    title_ar = json['title_ar'];
    title = json['title'];
    content_ar = json['content_ar'];
    created_at = json['created_at'];
    updated_at = json['updated_at'];
  }
}
