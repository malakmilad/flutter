class MessageModel {
  String body;
  String id;
  MessageModel({required this.body, required this.id});
  factory MessageModel.formjson(json) {
    return MessageModel(
      body: json['body'],
      id: json['id'],
    );
  }
}
