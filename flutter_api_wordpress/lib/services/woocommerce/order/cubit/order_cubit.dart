import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/order/order_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:wp_json_api/models/responses/wc_customer_info_response.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderInitial());
  static OrderCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  final Dio dio = Dio();
  OrdersModel? orderModels;
  void createOrder({
    required int? customerId,
    required String? total,
    required String? paymentMethod,
    required List<LineItems>? lineItems,
    required List<Billing>? billing,
    required List<Shipping>? shipping,
  }) async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    emit(OrderLoading());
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
        orderModels = OrdersModel.fromArray(response.data);
        emit(OrderLoaded());
      } else {
        throw Exception('Failed to load categories');
      }
    } on DioException catch (e) {
      print('DioError: $e');
      emit(OrderError());
    } catch (e) {
      print('Error: $e');
      emit(OrderError());
      throw Exception('Unexpected error occurred');
    }
  }

  Future<void> getOrder({
    required int? customer,
  }) async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    emit(OrderLoading());
    try {
      final response = await dio.get(
        '${apiUrl + ORDER}?customer=$customer',
      );
      if (response.statusCode == 200) {
        orderModels = OrdersModel.fromArray(response.data);
        emit(OrderLoaded());
      } else {
        throw Exception('Failed to load categories');
      }
    } on DioException catch (e) {
      print('DioError: $e');
      emit(OrderError());
    } catch (e) {
      print('Error: $e');
      emit(OrderError());
      throw Exception('Unexpected error occurred');
    }
  }
}
