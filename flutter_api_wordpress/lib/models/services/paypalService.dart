import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/cart/cart_item.dart';
import 'package:flutter_api_wordpress/services/woocommerce/cart/cubit/cart_cubit.dart';
import 'package:provider/provider.dart';

class PaypalService {
  String returnURL = 'return.test.com';
  String cancelURL = 'cancel.test.com';
  Future<String?> getAccessToken() async {
    try {
      var authToken = base64.encode(utf8.encode('$Client_ID:$Secret_key'));
      var response = await Dio().post(
        '$Sandbox_URL/v1/oauth2/token?grant_type=client_credentials',
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Basic $authToken',
            HttpHeaders.contentTypeHeader: "application/x-www-form-urlencoded",
          },
        ),
      );
      if (response.statusCode == 200) {
        final body = response.data;
        return body['access_token'];
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }

  Map<dynamic, dynamic> defaultCurrency = {
    "symbol": "USD",
    "decimalDigits": 2,
    "symbolBeforeTheNumber": true,
    "currency": "usd"
  };
  Map<String, dynamic> getOrderParams(BuildContext context) {
    var cartModel = Provider.of<CartCubit>(context, listen: false);
    cartModel.getCartItems(userId: 3);
    List<Map<String, dynamic>> items = [];
    cartModel.cartItem?.data.forEach((Datum item) {
      items.add({
        "name": item.productName,
        "quantity": item.qty,
        "price": item.productSalePrice,
        "currency": defaultCurrency["currency"]
      });
    });
    String totalAmount = "30000";
    String subTotalAmount = "30000";
    String shippingCost = '0';
    int shippingDiscountCost = 0;
    Map<String, dynamic> temp = {
      "intent": "sale",
      "payer": {"payment_method": "paypal"},
      "transactions": [
        {
          "amount": {
            "total": totalAmount,
            "currency": defaultCurrency["currency"],
            "details": {
              "subtotal": subTotalAmount,
              "shipping": shippingCost,
              "shipping_discount": ((-1.0) * shippingDiscountCost).toString()
            }
          },
          "description": "the payment transaction description",
          "payment_options": {
            "allowed_payment_method": "instant_funding_source"
          },
          "item_list": {
            "items": items,
          }
        }
      ],
      "note_to_payer": "contact us for any question on your order",
      "redirect_urls": {"return_url": returnURL, "cancel_url": cancelURL}
    };
    return temp;
  }

  Future<Map<String, String>?> createPaypalPayment(
    transaction,
    accessToken,
  ) async {
    try {
      var response = await Dio().post(
        "$Sandbox_URL/v1/payment/paypal",
        data: jsonEncode(transaction),
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer $accessToken',
            HttpHeaders.contentTypeHeader: "application/json",
          },
        ),
      );
      final body = response.data;
      if (response.statusCode == 200) {
        if (body["links"] != null && body["links"].length > 0) {
          List links = body['links'];
          String executeUrl = "";
          String approvalURL = "";
          final item = links.firstWhere(
            (o) => o['rel'] == "approval_url",
            orElse: () => null,
          );
          if (item != null) {
            approvalURL = item["href"];
          }
          final item1 = links.firstWhere(
            (o) => o['rel'] == "execute",
            orElse: () => null,
          );
          if (item1 != null) {
            executeUrl = item1["href"];
          }
          return {"executeUrl": executeUrl, "approvalUrl": approvalURL};
        }
        return null;
      } else {
        throw Exception(body["message"]);
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<String?> excutePayment(
    url,
    payerId,
    accessToken,
  ) async {
    try {
      var response = await Dio().post(
        url,
        data: jsonEncode({"payer_id": payerId}),
        options: Options(
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer $accessToken',
            HttpHeaders.contentTypeHeader: "application/json",
          },
        ),
      );
      final body = response.data;
      if (response.statusCode == 200) {
        return body["id"];
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
