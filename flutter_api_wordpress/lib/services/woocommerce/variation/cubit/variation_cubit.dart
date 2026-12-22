import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_api_wordpress/constants.dart';
import 'package:flutter_api_wordpress/end_points.dart';
import 'package:flutter_api_wordpress/models/varibles/variable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'variation_state.dart';

class VariationCubit extends Cubit<VariationState> {
  VariationCubit() : super(VariationInitial());
  static VariationCubit get(BuildContext context) {
    return BlocProvider.of(context);
  }

  final Dio dio = Dio();
  Variables? variables;
  Future<List<VariableProduct>> getVariableProducts({
    required int? productId,
  }) async {
    String username = Consumer_key;
    String password = Consumer_secret;
    String basicAuth =
        'Basic ' + base64.encode(utf8.encode('$username:$password'));
    dio.options.headers['Authorization'] = basicAuth;
    emit(VariationLoading());
    try {
      final response =
          await dio.get('$apiUrl$Json$PRODUCT$productId$Variation');
      final body = response.data as List;
      if (response.statusCode == 200) {
        // return body.map((e) {
        //   final map = e as Map<String, dynamic>;
        //   return VariableProduct(
        //     id: map['id'],
        //     sku: map['sku'],
        //     price: map['price'],
        //     regularPrice: map['regular_price'],
        //     salePrice: map['sale_price'],
        //     attributes: map['attributes'],
        //   );
        // }).toList();
      }
    } on SocketException {
      throw Exception("Network Connectivity Error");
    }
    throw Exception("Fetch Data Error");
  }
}
