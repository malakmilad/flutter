class CartItem {
  bool status;
  List<Datum> data;

  CartItem({
    required this.status,
    required this.data,
  });
  factory CartItem.fromJson(Map<String, dynamic> json) {
    List<dynamic> dataJson = json['data'];
    List<Datum> allData = dataJson.map((data) => Datum.fromJson(data)).toList();

    return CartItem(
      status: json['status'],
      data: allData,
    );
  }
}

class Datum {
  int? productId;
  String? productName;
  String? productRegularPrice;
  String? productSalePrice;
  String? thumbnail;
  int? qty;
  int? lineSubtotal;
  int? lineTotal;

  Datum({
    required this.productId,
    required this.productName,
    required this.productRegularPrice,
    required this.productSalePrice,
    required this.thumbnail,
    required this.qty,
    required this.lineSubtotal,
    required this.lineTotal,
  });

  factory Datum.fromJson(Map<String, dynamic> json) {
    return Datum(
      productId: json['product_id'],
      productName: json['product_name'],
      productRegularPrice: json['product_regular_price'],
      productSalePrice: json['product_sale_price'],
      thumbnail: json['thumbnail'],
      qty: json['qty'],
      lineSubtotal: json['line_subtotal'],
      lineTotal: json['line_total'],
    );
  }
}
