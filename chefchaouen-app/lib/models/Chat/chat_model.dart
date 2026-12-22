class ChatModel {
  int? id;
  String? title;
  String? title_ar;
  String? image;
  ChatModel.forJson(Map<dynamic, dynamic>? json) {
    id = json!['id'];
    image = json['image'];
    title = json['title'];
    title_ar = json['title_ar'];
  }
}
