import 'package:wp_json_api/models/responses/wc_customer_info_response.dart';

class OrdersModel {
  List<OrderModel> orders = [];
  OrdersModel.fromArray(List<dynamic> list) {
    for (var element in list) {
      orders.add(OrderModel.fromJson(element));
    }
  }
}

class OrderModel {
  int? id;
  int? customerId;
  String? status;
  String? currency;
  DateTime? dateCreated;
  String? total;
  Billing? billing;
  Shipping? shipping;
  String? paymentMethod;
  List<LineItems>? lineItems;
  OrderModel({
    required this.id,
    required this.customerId,
    required this.status,
    required this.currency,
    required this.dateCreated,
    required this.total,
    required this.billing,
    required this.shipping,
    required this.paymentMethod,
    required this.lineItems,
  });
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      customerId: json['customer_id'],
      status: json['status'],
      currency: json['currency'],
      dateCreated: DateTime.parse(json['date_created']),
      total: json['total'],
      billing:
          json['billing'] != null ? Billing.fromJson(json['billing']) : null,
      shipping:
          json['shipping'] != null ? Shipping.fromJson(json['shipping']) : null,
      paymentMethod: json['payment_method'],
      lineItems: (json['line_items'] as List<dynamic>?)
          ?.map((e) => LineItems.fromJson(e))
          .toList(),
    );
  }
}

class LineItems {
  String? name;
  int? productId;
  int? variationId;
  int? quantity;
  String? total;
  int? price;
  LineItems({
    required this.name,
    required this.productId,
    required this.variationId,
    required this.quantity,
    required this.price,
  });
  LineItems.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    productId = json['product_id'];
    variationId = json['variation_id'];
    quantity = json['quantity'];
    price = json['price'];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'name': name,
      'product_id': productId,
      'variation_id': variationId,
      'quantity': quantity,
      'price': price,
    };
    return data;
  }
}
