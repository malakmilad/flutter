class PointModels {
  List<PointModel> points = [];
  PointModels.fromArray(List<dynamic> list) {
    for (var element in list) {
      points.add(PointModel.fromJson(element));
    }
  }
}

class PointModel {
  int? clientId;
  String? clientName;
  String? clientAmount;
  PointModel({
    this.clientId,
    this.clientName,
    this.clientAmount,
  });
  PointModel.fromJson(Map<String, dynamic> json) {
    clientId = json['client']['id'];
    clientName = json['client']['name'];
    clientAmount = json['client']['amount'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['client']['id'] = this.clientId;
    data['client']['name'] = this.clientName;
    data['client']['amount'] = this.clientAmount;
    return data;
  }
}
