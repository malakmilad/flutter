class GroupUserModel {
  int? userId;
  String? userImage;
  String? userName;
  GroupUserModel.fromJson(Map<dynamic, dynamic>? json) {
    userId = json!['id'];
    userImage = json['image'];
    userName = json['name'];
  }
}
