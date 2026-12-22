import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/customer/customer_model.dart';
import 'package:flutter_api_wordpress/models/order/order_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:wp_json_api/models/responses/wc_customer_info_response.dart';

part 'customer_state.dart';

class CustomerCubit extends Cubit<CustomerState> {
  CustomerCubit() : super(CustomerInitial());
  static CustomerCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  CustomerModel? customerModel;
  final Dio dio = Dio();

  Future<void> customerDetails({required int? customerId}) async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    emit(CustomerLoading());

    try {
      final response = await dio.get('${apiUrl + CUSTOMER}/$customerId');
      if (response.statusCode == 200) {
        customerModel = CustomerModel.fromJson(response.data);
        emit(CustomerLoaded());
      } else {
        throw Exception('Failed to load categories');
      }
    } on DioException catch (e) {
      print('DioError: $e');
      emit(CustomerError());
      throw e;
    } catch (e) {
      print('Error: $e');
      emit(CustomerError());
      throw Exception('Unexpected error occurred');
    }
  }

  OrderModel? orderModel;
  void createOrder({
    required int? customerId,
    required String? total,
    required String? paymentMethod,
    required List<LineItems> lineItems,
    required Billing billing,
    required Shipping shipping,
  }) async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;

    try {
      final response = await dio.post(
        apiUrl + ORDER,
        data: {
          'customer_id': customerId,
          'total': total,
          'paymentMethod': paymentMethod,
          'lineItems': lineItems,
          'billing': billing,
          'shipping': shipping,
        },
      );
      if (response.statusCode == 200) {
        orderModel = OrderModel.fromJson(response.data);
      } else {
        throw Exception('Failed to load categories');
      }
    } on DioException catch (e) {
      print('DioError: $e');
    } catch (e) {
      print('Error: $e');
      throw Exception('Unexpected error occurred');
    }
  }

  // fetchShippingDetails() async {
  //   customerModel = await customerDetails();
  // }
}
