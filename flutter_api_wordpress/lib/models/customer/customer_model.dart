import 'package:wp_json_api/models/responses/wc_customer_info_response.dart';

class CustomerModel {
  int? id;
  String? firstName;
  String? lastName;
  Billing? billing;
  Shipping? shipping;
  CustomerModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.billing,
    required this.shipping,
  });
  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'],
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      billing:
          json['billing'] != null ? Billing.fromJson(json['billing']) : null,
      shipping:
          json['shipping'] != null ? Shipping.fromJson(json['shipping']) : null,
    );
  }
}
