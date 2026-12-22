import 'package:wp_json_api/models/responses/wc_customer_info_response.dart';

class CreateOrderModel {
  String? paymentMethod;
  String? paymentMethodTitle;
  bool? setPaid;
  Billing? billing;
  Shipping? shipping;
  List<LineItems>? lineItems;
  List<ShippingLines>? shippingLines;
  CreateOrderModel({
    required this.paymentMethod,
    required this.paymentMethodTitle,
    required this.setPaid,
    required this.billing,
    required this.shipping,
    required this.lineItems,
    required this.shippingLines,
  });
  factory CreateOrderModel.fromJson(Map<String, dynamic> json) {
    return CreateOrderModel(
      paymentMethod: json['payment_method'],
      paymentMethodTitle: json['payment_method_title'],
      setPaid: json['set_paid'],
      billing:
          json['billing'] != null ? Billing.fromJson(json['billing']) : null,
      shipping:
          json['shipping'] != null ? Shipping.fromJson(json['shipping']) : null,
      lineItems: (json['line_items'] as List<dynamic>?)
          ?.map((e) => LineItems.fromJson(e))
          .toList(),
      shippingLines: (json['shipping_lines'] as List<dynamic>?)
          ?.map((e) => ShippingLines.fromJson(e))
          .toList(),
    );
  }
}

class LineItems {
  int? productId;
  int? quantity;
  int? variationId;
  LineItems({
    required this.productId,
    required this.quantity,
    required this.variationId,
  });
  factory LineItems.fromJson(Map<String, dynamic> json) {
    return LineItems(
      productId: json['method_id'],
      quantity: json['method_title'],
      variationId: json['total'],
    );
  }
}

class ShippingLines {
  String? methodId;
  String? methodTitle;
  String? total;
  ShippingLines({
    required this.methodId,
    required this.methodTitle,
    required this.total,
  });
  factory ShippingLines.fromJson(Map<String, dynamic> json) {
    return ShippingLines(
      methodId: json['method_id'],
      methodTitle: json['method_title'],
      total: json['total'],
    );
  }
}
