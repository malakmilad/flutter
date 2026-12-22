class MessageModel {
  String? userImage;
  String? msgText;
  String? senderName;
  int? senderId;
  String? msgDate;

  MessageModel({
    this.userImage,
    this.msgDate,
    this.senderId,
    this.msgText,
    this.senderName,
  });

  MessageModel.fromJson(Map<dynamic, dynamic>? json) {
    msgText = json!['message'];
    msgDate = json['msgTime'];
    senderName = json['senderName'];
    userImage = json['image'];
    senderId = json['senderId'];
  }

  Map<dynamic, dynamic> toMap() {
    return {
      'message': msgText,
      'msgTime': msgDate,
      'senderName': senderName,
      'image': userImage,
      'senderId': senderId,
    };
  }
}
